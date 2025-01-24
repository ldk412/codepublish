-- @owner: huangwei
-- @testpoint: create gin index:数据插入后创建gin索引，数据类型为tevevtor以及数组合理报错

SET enable_seqscan = off;
RESET enable_indexscan;
RESET enable_bitmapscan;

-- 显示当前参数设置
SHOW enable_seqscan;
SHOW enable_indexscan;
SHOW enable_bitmapscan;

-- 创建行存储表
DROP TABLE IF EXISTS test_gin_2;
CREATE TABLE test_gin_2 (id INT, first_name TEXT, last_name TEXT);

DROP TABLE IF EXISTS test_gin_row1;
DROP TABLE IF EXISTS test_gin_row2;
CREATE TABLE test_gin_row1 (id INT, info INT[]);
CREATE TABLE test_gin_row2 (id INT, first_name TEXT, last_name TEXT);

-- 插入数据
INSERT INTO test_gin_2 SELECT id, md5(random()::text), md5(random()::text)
FROM (SELECT * FROM generate_series(1, 2000000) AS id) AS x;

INSERT INTO test_gin_row1 SELECT g, ARRAY[1, g % 5, g]
FROM generate_series(1, 200000) g;

INSERT INTO test_gin_row2 SELECT id, md5(random()::text), md5(random()::text)
FROM (SELECT * FROM generate_series(1, 200000) AS id) AS x;

-- 创建 GIN 索引,执行时间较长
CREATE INDEX test_gin_2_first_name_idx ON test_gin_2 USING GIN(to_tsvector('english', first_name));
CREATE INDEX test_gin_row1_idx ON test_gin_row1 USING GIN(info);
CREATE INDEX test_gin_row2_first_name_idx ON test_gin_row2 USING GIN(to_tsvector('english', first_name));

-- 查询
EXPLAIN SELECT * FROM test_gin_2
        WHERE to_tsvector('english', first_name) @@ to_tsquery('english', 'test')
        ORDER BY id, first_name, last_name;

EXPLAIN SELECT * FROM test_gin_row1
        WHERE info @> '{2}' AND info @> '{22}'
        ORDER BY id, info;

EXPLAIN SELECT * FROM test_gin_row2
        WHERE to_tsvector('english', first_name) @@ to_tsquery('english', 'test')
        ORDER BY id, first_name, last_name;

-- 清理环境
DROP TABLE IF EXISTS test_gin_2;
DROP TABLE IF EXISTS test_gin_row1;
DROP TABLE IF EXISTS test_gin_row2;