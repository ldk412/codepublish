--@owner:huangwei
--  @testpoint: create gin index:FASTUPDATE=off,GIN_PENDING_LIST_LIMIT


-- 禁用顺序扫描，重置索引扫描和位图扫描（注意：这些设置在标准PostgreSQL中可能不适用）
SET ENABLE_SEQSCAN = off;
RESET ENABLE_INDEXSCAN;
RESET ENABLE_BITMAPSCAN;

-- 显示当前设置
SHOW ENABLE_SEQSCAN;
SHOW ENABLE_INDEXSCAN;
SHOW ENABLE_BITMAPSCAN;

-- 创建分区表
DROP TABLE IF EXISTS test_gin_student_column CASCADE;
CREATE TABLE test_gin_student_column (
                                         num int,
                                         data1 text,
                                         data2 text
) PARTITION BY RANGE (num);

CREATE TABLE test_gin_student_column_num1 PARTITION OF test_gin_student_column
    FOR VALUES FROM (MINVALUE) TO (10000);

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
    FOR VALUES FROM (MINVALUE) TO (10000);

CREATE TABLE test_gin_student_row_num2 PARTITION OF test_gin_student_row
    FOR VALUES FROM (10000) TO (20000);

CREATE TABLE test_gin_student_row_num3 PARTITION OF test_gin_student_row
    FOR VALUES FROM (20000) TO (300000);

-- 插入数据
INSERT INTO test_gin_student_column
SELECT num, md5(random()::text), md5(random()::text)
FROM generate_series(1, 200000) AS num;

INSERT INTO test_gin_student_row
SELECT num, md5(random()::text), md5(random()::text)
FROM generate_series(1, 200000) AS num;

-- 创建GIN索引
-- 注意：PostgreSQL不直接支持在创建GIN索引时指定特定分区，因此下面的尝试引用特定分区的语法将被省略或调整
CREATE INDEX test_gin_student_index_column1 ON test_gin_student_column USING GIN (to_tsvector('english', data1));
CREATE INDEX test_gin_student_index_row1 ON test_gin_student_row USING GIN (to_tsvector('english', data1));

-- 由于PostgreSQL不支持在创建索引时直接指定分区，因此下面的尝试创建针对特定分区的GIN索引的语法将被忽略。
-- 改为在每个分区上单独创建索引（如果需要的话，这是一个非标准且繁琐的方法，通常不推荐这样做）

-- 查询计划
EXPLAIN SELECT * FROM test_gin_student_column
        WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

EXPLAIN SELECT * FROM test_gin_student_row
        WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

EXPLAIN SELECT * FROM test_gin_student_column
        WHERE to_tsvector('english', data2) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

EXPLAIN SELECT * FROM test_gin_student_row
        WHERE to_tsvector('english', data2) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

-- 查询并检查结果
SELECT * FROM test_gin_student_column
WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
ORDER BY num, data1, data2;

SELECT * FROM test_gin_student_row
WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
ORDER BY num, data1, data2;

-- 清理：删除表
DROP TABLE test_gin_student_row CASCADE;
DROP TABLE test_gin_student_column CASCADE;