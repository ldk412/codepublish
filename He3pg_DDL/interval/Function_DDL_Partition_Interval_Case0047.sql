--@owner:huangwei
-- @testpoint: 分区,创建分区表索引


-- 删除索引（如果存在）
DROP INDEX IF EXISTS pt_idx_001;

-- 删除表（如果存在）
DROP TABLE IF EXISTS table1;

-- 创建分区表
CREATE TABLE table1 (
                        col_1 SMALLINT,
                        col_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE NOT NULL,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
)
    PARTITION BY RANGE (col_4);

-- 创建分区
CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');

CREATE TABLE table1_p2 PARTITION OF table1
    FOR VALUES FROM ('2025-03-01') TO ('2025-03-31');

CREATE TABLE table1_p3 PARTITION OF table1
    FOR VALUES FROM ('2025-04-01') TO ('2025-04-30');

-- 在每个分区上单独创建索引
CREATE INDEX table1_p1_col4_idx ON table1_p1 (col_4);
CREATE INDEX table1_p2_col4_idx ON table1_p2 (col_4);
CREATE INDEX table1_p3_col4_idx ON table1_p3 (col_4);

-- 删除索引和表
DROP INDEX IF EXISTS table1_p1_col4_idx;
DROP INDEX IF EXISTS table1_p2_col4_idx;
DROP INDEX IF EXISTS table1_p3_col4_idx;
DROP TABLE IF EXISTS table1;