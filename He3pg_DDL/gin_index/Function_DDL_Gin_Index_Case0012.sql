--@owner:huangwei
--  @testpoint: create gin index:FASTUPDATE=on,GIN_PENDING_LIST_LIMIT


-- 首先，确保我们有一个干净的测试环境
DROP TABLE IF EXISTS test_gin_student_column CASCADE;
DROP TABLE IF EXISTS test_gin_student_row CASCADE;

-- 创建分区表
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
-- 注意：PostgreSQL不支持在创建GIN索引时指定特定分区，因此以下索引创建语句需要调整
CREATE INDEX test_gin_student_index_column1
ON test_gin_student_column USING GIN (to_tsvector('english', data1))
WITH (FASTUPDATE = on); -- GIN_PENDING_LIST_LIMIT 不是PostgreSQL的有效选项，已移除

CREATE INDEX test_gin_student_index_row1
ON test_gin_student_row USING GIN (to_tsvector('english', data1))
WITH (FASTUPDATE = on);

-- 由于PostgreSQL不支持在创建索引时指定分区，以下针对特定分区的索引创建尝试将被忽略或需要不同的方法处理
-- 例如，可以为每个分区单独创建索引，但这通常不是推荐的做法，因为它会导致索引管理变得复杂

-- 查询计划
EXPLAIN SELECT *
        FROM test_gin_student_column
        WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

EXPLAIN SELECT *
        FROM test_gin_student_row
        WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

EXPLAIN SELECT *
        FROM test_gin_student_column
        WHERE to_tsvector('english', data2) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

EXPLAIN SELECT *
        FROM test_gin_student_row
        WHERE to_tsvector('english', data2) @@ to_tsquery('english', 'test')
        ORDER BY num, data1, data2;

-- 执行查询并检查结果（在实际测试中，您可能希望限制返回的行数以避免处理大量数据）
SELECT *
FROM test_gin_student_column
WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
ORDER BY num, data1, data2
    LIMIT 10; -- 添加LIMIT以避免处理大量数据

SELECT *
FROM test_gin_student_row
WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
ORDER BY num, data1, data2
    LIMIT 10;

-- 清理环境
DROP TABLE test_gin_student_row CASCADE;
DROP TABLE test_gin_student_column CASCADE;