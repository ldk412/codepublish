--@owner:huangwei
--  @testpoint: create gin index:创建gin索引后数据插，数据类型为tevevtor以及数组

-- 删除已存在的表（如果存在）
DROP TABLE IF EXISTS test_gin_2 CASCADE;
DROP TABLE IF EXISTS test_gin_row1 CASCADE;
DROP TABLE IF EXISTS test_gin_row2 CASCADE;

-- 创建列存储表
CREATE TABLE test_gin_2 (
                            id INT,
                            first_name TEXT,
                            last_name TEXT
);

-- 创建行存储表
CREATE TABLE test_gin_row1 (
                               id INT,
                               info INT[]
);

CREATE TABLE test_gin_row2 (
                               id INT,
                               first_name TEXT,
                               last_name TEXT
);

-- 创建GIN索引
-- 失败（列存储表，带LOCAL关键字，这不是标准PostgreSQL语法）
-- CREATE INDEX test_gin_2_first_name_idx ON test_gin_2 USING GIN(to_tsvector('english', first_name)) LOCAL;

-- 成功（列存储表）
CREATE INDEX test_gin_2_first_name_idx ON test_gin_2 USING GIN(to_tsvector('english', first_name));

-- 失败（行存储表，带LOCAL关键字，这不是标准PostgreSQL语法）
-- CREATE INDEX test_gin_row1_idx ON test_gin_row1 USING GIN(info) LOCAL;

-- 成功（行存储表）
CREATE INDEX test_gin_row1_idx ON test_gin_row1 USING GIN(info);

-- 成功（行存储表）
CREATE INDEX test_gin_row2_first_name_idx ON test_gin_row2 USING GIN(to_tsvector('english', first_name));

-- 插入数据
INSERT INTO test_gin_2
SELECT id, md5(random()::TEXT), md5(random()::TEXT)
FROM generate_series(1, 200000) AS id;

INSERT INTO test_gin_row1
SELECT g, ARRAY[1, g % 5, g]
FROM generate_series(1, 200000) AS g;

INSERT INTO test_gin_row2
SELECT id, md5(random()::TEXT), md5(random()::TEXT)
FROM generate_series(1, 200000) AS id;

-- 查询并解释计划
EXPLAIN ANALYZE
SELECT * FROM test_gin_2
WHERE to_tsvector('english', first_name) @@ to_tsquery('english', 'test')
ORDER BY id, first_name, last_name;

EXPLAIN ANALYZE
SELECT * FROM test_gin_row1
WHERE info @> ARRAY[2] AND info @> ARRAY[22]
ORDER BY id, info;

EXPLAIN ANALYZE
SELECT * FROM test_gin_row2
WHERE to_tsvector('english', first_name) @@ to_tsquery('english', 'test')
ORDER BY id, first_name, last_name;

-- 清理：删除表
DROP TABLE IF EXISTS test_gin_2 CASCADE;
DROP TABLE IF EXISTS test_gin_row1 CASCADE;
DROP TABLE IF EXISTS test_gin_row2 CASCADE;
