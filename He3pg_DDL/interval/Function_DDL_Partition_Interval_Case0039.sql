--@owner:huangwei
-- @testpoint: 分区,使用TABLESPACE，合理报错

-- 删除表（如果存在）
DROP TABLE IF EXISTS partition_table_001;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS tsp1;
DROP TABLESPACE IF EXISTS tsp2;
DROP TABLESPACE IF EXISTS tsp3;

-- 创建表空间
--ERROR: he3pg is not support user define tablespace yet
CREATE TABLESPACE tsp1 LOCATION '/path/to/tsp1';
CREATE TABLESPACE tsp2 LOCATION '/path/to/tsp2';

-- 创建分区表
CREATE TABLE partition_table_001 (
                                     col_1 SMALLINT,
                                     col_2 CHAR(30),
                                     col_3 INT,
                                     col_4 DATE,
                                     col_5 BOOLEAN,
                                     col_6 NCHAR(30),
                                     col_7 FLOAT
) PARTITION BY RANGE (col_4);

-- 创建分区
CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01') TABLESPACE tsp1;

CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01') TABLESPACE tsp2;

CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-04-01') TO ('2020-05-01') TABLESPACE tsp1;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS tsp1;
DROP TABLESPACE IF EXISTS tsp2;
DROP TABLESPACE IF EXISTS tsp3;

-- 删除表
DROP TABLE IF EXISTS partition_table_001;