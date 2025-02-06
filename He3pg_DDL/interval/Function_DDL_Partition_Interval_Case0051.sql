--@owner:huangwei
-- @testpoint: 分区,创建分区表索引：LOCAL索引,自动分配的分区索引名被占用


-- 删除索引（如果存在）
DROP INDEX IF EXISTS pt_idx_001;

-- 删除表（如果存在）
DROP TABLE IF EXISTS table1;

-- 创建分区表
CREATE TABLE table1 (
                        col_1 SMALLINT,
                        col_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
)
    PARTITION BY RANGE (col_4);

-- 创建分区
CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');

CREATE TABLE table1_p2 PARTITION OF table1
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');

CREATE TABLE table1_p3 PARTITION OF table1
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');

-- 插入数据
INSERT INTO table1 VALUES (1, 'aaa', 1, '2020-02-23', true, 'aaa', 1.1);
INSERT INTO table1 VALUES (2, 'bbb', 2, '2020-03-23', false, 'bbb', 2.2);
INSERT INTO table1 VALUES (3, 'ccc', 3, '2020-04-23', true, 'ccc', 3.3);
INSERT INTO table1 VALUES (4, 'ddd', 4, '2020-05-23', false, 'ddd', 4.4);
--ERROR: no partition of relation "table1" found for row
INSERT INTO table1 VALUES (5, 'eee', 5, '2020-06-23', true, 'eee', 5.5);
INSERT INTO table1 VALUES (6, 'fff', 6, '2020-07-23', false, 'fff', 6.6);

-- 在每个分区上单独创建索引
CREATE INDEX table1_p1_col4_idx ON table1_p1 (col_4);
CREATE INDEX table1_p2_col4_idx ON table1_p2 (col_4);
CREATE INDEX table1_p3_col4_idx ON table1_p3 (col_4);

-- 插入更多数据
--ERROR: no partition of relation "table1" found for row
INSERT INTO table1 VALUES (7, 'fff', 7, '2020-08-23', false, 'fff', 7.7);
INSERT INTO table1 VALUES (8, 'fff', 7, '2020-09-23', false, 'fff', 7.7);

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'table1'
ORDER BY c.relname;

-- 删除索引和表
DROP INDEX IF EXISTS table1_p1_col4_idx;
DROP INDEX IF EXISTS table1_p2_col4_idx;
DROP INDEX IF EXISTS table1_p3_col4_idx;
DROP TABLE IF EXISTS table1;