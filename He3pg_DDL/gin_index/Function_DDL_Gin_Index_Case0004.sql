-- @owner:huangwei
-- @testpoint: create gin index:分区表创建gin索引后数据插入，数据类型为tevevtor以及数组

-- 设置查询计划选项（PostgreSQL的特定设置）
SET ENABLE_SEQSCAN = off;
RESET ENABLE_INDEXSCAN;
RESET ENABLE_BITMAPSCAN;

-- 显示当前设置
SHOW ENABLE_SEQSCAN;
SHOW ENABLE_INDEXSCAN;
SHOW ENABLE_BITMAPSCAN;

-- 创建分区表（行存储，因为PostgreSQL默认是行存储）
DROP TABLE IF EXISTS test_gin_student_column CASCADE;
CREATE TABLE test_gin_student_column (
                                         num int,
                                         data1 text,
                                         data2 text
) PARTITION BY RANGE (num);

CREATE TABLE test_gin_student_column_num1 PARTITION OF test_gin_student_column
FOR VALUES FROM (1) TO (10000);

CREATE TABLE test_gin_student_column_num2 PARTITION OF test_gin_student_column
    FOR VALUES FROM (10000) TO (20000);

CREATE TABLE test_gin_student_column_num3 PARTITION OF test_gin_student_column
    FOR VALUES FROM (20000) TO (300000);

DROP TABLE IF EXISTS test_gin_student_row CASCADE;
CREATE TABLE test_gin_student_row (
                                      num int,
                                      data1 text,
                                      data2 text
) PARTITION BY RANGE (num);

CREATE TABLE test_gin_student_row_num1 PARTITION OF test_gin_student_row
    FOR VALUES FROM (1) TO (10000);

CREATE TABLE test_gin_student_row_num2 PARTITION OF test_gin_student_row
    FOR VALUES FROM (10000) TO (20000);

CREATE TABLE test_gin_student_row_num3 PARTITION OF test_gin_student_row
    FOR VALUES FROM (20000) TO (300000);

-- 创建GIN索引（不需要指定分区，PostgreSQL会自动处理）
CREATE INDEX test_gin_student_index_column1 ON test_gin_student_column USING GIN(to_tsvector('english', data1));
CREATE INDEX test_gin_student_index_row1 ON test_gin_student_row USING GIN(to_tsvector('english', data1));

-- 注意：在标准PostgreSQL中，不能为特定分区单独创建GIN索引。
-- 索引将自动应用于所有分区。

-- 插入数据
INSERT INTO test_gin_student_column SELECT num, md5(random()::text), md5(random()::text) FROM generate_series(1, 200000) AS num;
INSERT INTO test_gin_student_row SELECT num, md5(random()::text), md5(random()::text) FROM generate_series(1, 200000) AS num;

-- 查询并解释计划
EXPLAIN ANALYZE
SELECT * FROM test_gin_student_column WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;

EXPLAIN ANALYZE
SELECT * FROM test_gin_student_row WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;

-- 查询并检查结果（在实际使用中，您可能希望限制结果集的大小以避免性能问题）
SELECT * FROM test_gin_student_column WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2 LIMIT 10;
SELECT * FROM test_gin_student_row WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2 LIMIT 10;

-- 清理：删除表
DROP TABLE test_gin_student_column CASCADE;
DROP TABLE test_gin_student_row CASCADE;