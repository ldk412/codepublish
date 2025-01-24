--@owner:huangwei
--  @testpoint: create gin index:分区表数据插入后创建gin索引，数据类型为tevevtor以及数组


-- 设置查询优化器参数
SET enable_seqscan = off;
RESET enable_indexscan;
RESET enable_bitmapscan;

-- 显示当前参数设置
SHOW enable_seqscan;
SHOW enable_indexscan;
SHOW enable_bitmapscan;

-- 创建分区表（列存储表）
DROP TABLE IF EXISTS test_gin_student_column;
CREATE TABLE test_gin_student_column (
                                         num INT,
                                         data1 TEXT,
                                         data2 TEXT
) PARTITION BY RANGE (num);

-- 创建分区表（行存储表）
DROP TABLE IF EXISTS test_gin_student_row;
CREATE TABLE test_gin_student_row (
                                      num INT,
                                      data1 TEXT,
                                      data2 TEXT
) PARTITION BY RANGE (num);

DROP TABLE IF EXISTS test_gin_student_row2;
CREATE TABLE test_gin_student_row2 (
                                       id INT,
                                       info INT[]
) PARTITION BY RANGE (id);

-- 创建分区
CREATE TABLE test_gin_student_column_num1 PARTITION OF test_gin_student_column FOR VALUES FROM (MINVALUE) TO (10000);
CREATE TABLE test_gin_student_column_num2 PARTITION OF test_gin_student_column FOR VALUES FROM (10000) TO (20000);
CREATE TABLE test_gin_student_column_num3 PARTITION OF test_gin_student_column FOR VALUES FROM (20000) TO (300000);

CREATE TABLE test_gin_student_row_num1 PARTITION OF test_gin_student_row FOR VALUES FROM (MINVALUE) TO (10000);
CREATE TABLE test_gin_student_row_num2 PARTITION OF test_gin_student_row FOR VALUES FROM (10000) TO (20000);
CREATE TABLE test_gin_student_row_num3 PARTITION OF test_gin_student_row FOR VALUES FROM (20000) TO (300000);

CREATE TABLE test_gin_student_row2_num1 PARTITION OF test_gin_student_row2 FOR VALUES FROM (MINVALUE) TO (10000);
CREATE TABLE test_gin_student_row2_num2 PARTITION OF test_gin_student_row2 FOR VALUES FROM (10000) TO (20000);
CREATE TABLE test_gin_student_row2_num3 PARTITION OF test_gin_student_row2 FOR VALUES FROM (20000) TO (300000);

-- 插入数据
INSERT INTO test_gin_student_column SELECT num, md5(random()::text), md5(random()::text)
FROM (SELECT * FROM generate_series(1, 200000) AS num) AS x;

INSERT INTO test_gin_student_row SELECT num, md5(random()::text), md5(random()::text)
FROM (SELECT * FROM generate_series(1, 200000) AS num) AS x;

INSERT INTO test_gin_student_row2 SELECT g, ARRAY[1, g % 5, g]
FROM generate_series(1, 200000) g;

-- 创建 GIN 索引
CREATE INDEX test_gin_student_index_column1 ON test_gin_student_column USING GIN(to_tsvector('english', data1));
CREATE INDEX test_gin_student_index_column2 ON test_gin_student_column USING GIN(to_tsvector('english', data2));

CREATE INDEX test_gin_student_index_row1 ON test_gin_student_row USING GIN(to_tsvector('english', data1));
CREATE INDEX test_gin_student_index_row2 ON test_gin_student_row USING GIN(to_tsvector('english', data2));

CREATE INDEX test_gin_student_row2_idx ON test_gin_student_row2 USING GIN(info);

-- 查询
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

EXPLAIN SELECT * FROM test_gin_student_row2
        WHERE info @> '{2}' AND info @> '{200001}'
        ORDER BY id, info;

-- 查询并检查结果
SELECT * FROM test_gin_student_column
WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
ORDER BY num, data1, data2;

SELECT * FROM test_gin_student_row
WHERE to_tsvector('english', data1) @@ to_tsquery('english', 'test')
ORDER BY num, data1, data2;

SELECT * FROM test_gin_student_row2
WHERE info @> '{2}' AND info @> '{200001}'
ORDER BY id, info;

-- 清理环境
DROP TABLE test_gin_student_row;
DROP TABLE test_gin_student_column;
DROP TABLE test_gin_student_row2;


