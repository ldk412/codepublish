-- @owner: guochongtao
-- @testpoint: list分区表创建多个索引

--step1:创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0036;
CREATE TABLE t_partition_list_0036 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0036_p1 PARTITION OF t_partition_list_0036 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0036_p2 PARTITION OF t_partition_list_0036 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0036_p3 PARTITION OF t_partition_list_0036 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0036_p4 PARTITION OF t_partition_list_0036 FOR VALUES IN (40);

-- Step2: 插入数据, expect:成功
DO $$
BEGIN
    FOR i IN 1..20 LOOP
        INSERT INTO t_partition_list_0036 (p_id, p_name, p_age) VALUES (10, 'Alice', 25);
        INSERT INTO t_partition_list_0036 (p_id, p_name, p_age) VALUES (20, 'Bob', 30);
        INSERT INTO t_partition_list_0036 (p_id, p_name, p_age) VALUES (30, 'Charlie', 35);
        INSERT INTO t_partition_list_0036 (p_id, p_name, p_age) VALUES (40, 'David', 40);
    END LOOP;
END;
$$;
/

-- Step3: 并行创建索引, expect:成功
DROP INDEX IF EXISTS partition_index_01;
CREATE INDEX partition_index_01 ON t_partition_list_0036 (p_id);

DROP INDEX IF EXISTS partition_index_02;
CREATE INDEX partition_index_02 ON t_partition_list_0036 (p_name);

-- Step4: 通过索引检索表中数据, expect:成功
EXPLAIN SELECT * FROM t_partition_list_0036 WHERE p_id = 10;

-- Step5: 清理数据, expect:成功
DROP INDEX IF EXISTS partition_index_01;
DROP INDEX IF EXISTS partition_index_02;
DROP TABLE IF EXISTS t_partition_list_0036;

