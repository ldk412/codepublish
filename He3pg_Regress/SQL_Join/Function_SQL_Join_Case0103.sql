-- @testpoint: Regress, Function, SQL_Join, 测试不同条件下的 Hash Join 行为
-- @owner: sunhuiying

-- Step 1: 创建表
CREATE TABLE simple AS SELECT generate_series(1, 20000) AS id, 'a'::VARCHAR;
CREATE TABLE bigger_than_it_looks AS SELECT generate_series(1, 20000) AS id, 'a'::VARCHAR;
CREATE TABLE extremely_skewed (id INT PRIMARY KEY, t TEXT);
CREATE TABLE wide (a INT, b INT, c INT, d INT, e INT); -- 创建缺失的表

-- Step 2: 更新统计信息
UPDATE pg_class SET reltuples = 1000 WHERE relname = 'bigger_than_it_looks';
UPDATE pg_class SET reltuples = 2 WHERE relname = 'extremely_skewed';

-- Step 3: 创建函数 find_hash
CREATE OR REPLACE FUNCTION find_hash(node JSON)
    RETURNS JSON LANGUAGE plpgsql
AS $$
DECLARE
    x JSON;
    child JSON;
BEGIN
    IF node->>'Node Type' = 'Hash' THEN
        RETURN node;
    ELSE
        FOR child IN SELECT json_array_elements(node->'Plans')
            LOOP
                x := find_hash(child);
                IF x IS NOT NULL THEN
                    RETURN x;
                END IF;
            END LOOP;
        RETURN NULL;
    END IF;
END;
$$;

-- Step 4: 创建函数 hash_join_batches
CREATE OR REPLACE FUNCTION hash_join_batches(query TEXT)
    RETURNS TABLE (original INT, final INT) LANGUAGE plpgsql
AS $$
DECLARE
    whole_plan JSON;
    hash_node JSON;
    query_clean TEXT;
BEGIN
    query_clean := regexp_replace(query, ';\s*$', ''); -- 去掉分号
    FOR whole_plan IN EXECUTE 'EXPLAIN (ANALYZE, FORMAT JSON) ' || query_clean
        LOOP
            hash_node := find_hash(json_extract_path(whole_plan, '0', 'Plan'));
            original := hash_node->>'Original Hash Batches';
            final := hash_node->>'Hash Batches';
            RETURN NEXT;
        END LOOP;
END;
$$;

-- Step 5: 测试非并行 Hash Join
BEGIN;
SAVEPOINT settings;
SET LOCAL max_parallel_workers_per_gather = 0;
SET LOCAL work_mem = '4MB';
EXPLAIN (COSTS OFF)
SELECT count(*) FROM simple r JOIN simple s USING (id);

SELECT count(*) FROM simple r JOIN simple s USING (id);

SELECT original > 1 AS initially_multibatch, final > original AS increased_batches
FROM hash_join_batches(
        $$
  SELECT count(*) FROM simple r JOIN simple s USING (id)
$$); -- 注意去掉分号

ROLLBACK TO SAVEPOINT settings;
COMMIT;

-- Step 6: 测试并行 Hash Join（Disabled）
BEGIN;
SAVEPOINT settings;
SET LOCAL max_parallel_workers_per_gather = 2;
SET LOCAL work_mem = '4MB';
SET LOCAL enable_parallel_hash = OFF;
EXPLAIN (COSTS OFF)
SELECT count(*) FROM simple r JOIN simple s USING (id);

SELECT count(*) FROM simple r JOIN simple s USING (id);

SELECT original > 1 AS initially_multibatch, final > original AS increased_batches
FROM hash_join_batches(
        $$
  SELECT count(*) FROM simple r JOIN simple s USING (id)
$$); -- 注意去掉分号

ROLLBACK TO SAVEPOINT settings;
COMMIT;

-- Step 7: 测试并行 Hash Join（Enabled）
BEGIN;
SAVEPOINT settings;
SET LOCAL max_parallel_workers_per_gather = 2;
SET LOCAL work_mem = '4MB';
SET LOCAL enable_parallel_hash = ON;
EXPLAIN (COSTS OFF)
SELECT count(*) FROM simple r JOIN simple s USING (id);

SELECT count(*) FROM simple r JOIN simple s USING (id);

SELECT original > 1 AS initially_multibatch, final > original AS increased_batches
FROM hash_join_batches(
        $$
  SELECT count(*) FROM simple r JOIN simple s USING (id)
$$); -- 注意去掉分号

ROLLBACK TO SAVEPOINT settings;
COMMIT;

-- Step 8: 清理表
DROP TABLE simple;
DROP TABLE bigger_than_it_looks;
DROP TABLE extremely_skewed;
DROP TABLE wide;