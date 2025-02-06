--@owner:huangwei
-- @testpoint: 分区,创建分区表索引：LOCAL表达式索引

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
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01');

CREATE TABLE table1_p2 PARTITION OF table1
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01');

CREATE TABLE table1_p3 PARTITION OF table1
    FOR VALUES FROM ('2020-04-01') TO ('2020-05-01');

-- 创建不可变函数
CREATE OR REPLACE FUNCTION extract_month(date) RETURNS TEXT IMMUTABLE AS $$
BEGIN
    RETURN SUBSTRING(TO_CHAR($1, 'YYYY-MM-DD'), 4, 1);
END;
$$ LANGUAGE plpgsql;

-- 在每个分区上单独创建索引
CREATE INDEX pt_idx_001 ON table1_p1 (extract_month(col_4));
CREATE INDEX pt_idx_002 ON table1_p2 (extract_month(col_4));
CREATE INDEX pt_idx_003 ON table1_p3 (extract_month(col_4));

-- 删除索引和表
DROP INDEX IF EXISTS pt_idx_001;
DROP INDEX IF EXISTS pt_idx_002;
DROP INDEX IF EXISTS pt_idx_003;
DROP TABLE IF EXISTS table1;