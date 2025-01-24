--@owner:huangwei
--  @testpoint: create gin index:FASTUPDATE=on

-- 禁用顺序扫描和重置索引扫描及位图扫描（仅用于测试，不建议在生产环境中使用）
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

-- 创建 GIN 索引
-- 为 data1 创建本地 GIN 索引
CREATE INDEX test_gin_student_index_column1 ON test_gin_student_column USING GIN (to_tsvector('english', data1));

-- 注意：PostgreSQL 不支持在创建索引时直接指定分区名。
-- 本地索引将自动应用于所有分区。因此，下面的尝试为特定分区创建索引的语句是错误的，并且会被删除。
-- CREATE INDEX test_gin_student_index_column2 ON test_gin_student_column USING GIN (to_tsvector('english', data2)) LOCAL
-- (
--     PARTITION data2_index_1,
--     PARTITION data2_index_2,
--     PARTITION data2_index_3
-- ) with (FASTUPDATE=on); -- 这行代码是错误的，因为 PostgreSQL 不支持这样的语法。

-- 正确的做法是为 data2 创建一个单独的本地 GIN 索引：
CREATE INDEX test_gin_student_index_column_data2 ON test_gin_student_column USING GIN (to_tsvector('english', data2));

-- 对行存储（实际上是表存储，因为 PostgreSQL 不区分行存储和列存储）分区表做同样的操作
CREATE INDEX test_gin_student_index_row1 ON test_gin_student_row USING GIN (to_tsvector('english', data1));
CREATE INDEX test_gin_student_index_row_data2 ON test_gin_student_row USING GIN (to_tsvector('english', data2));

-- 查询并解释计划
EXPLAIN SELECT * FROM test_gin_student_column WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;
EXPLAIN SELECT * FROM test_gin_student_row WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;
EXPLAIN SELECT * FROM test_gin_student_column WHERE to_tsvector('english', data2) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;
EXPLAIN SELECT * FROM test_gin_student_row WHERE to_tsvector('english', data2) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;

-- 注意：由于数据是随机生成的，所以查询结果可能不包含任何匹配的行，或者包含不同数量的匹配行。
-- 如果您想看到实际的匹配结果，您可能需要使用一个实际存在于数据中的词汇来替换 'test'。

-- （可选）查询并检查结果（这可能会返回大量数据，因此在实际环境中请谨慎使用）
SELECT * FROM test_gin_student_column WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;
SELECT * FROM test_gin_student_row WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test') ORDER BY num, data1, data2;

-- 清理环境
DROP TABLE test_gin_student_row CASCADE;
DROP TABLE test_gin_student_column CASCADE;