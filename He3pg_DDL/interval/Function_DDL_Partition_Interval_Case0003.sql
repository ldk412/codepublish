--@owner:huangwei
-- @date: 2021-02-18
-- @testpoint: 分区名长度超过63进行截取
-- 删除表（如果存在）
DROP TABLE IF EXISTS partition_table_001;

-- 创建表
CREATE TABLE partition_table_001 (
                                     col_1 SMALLINT,
                                     col_2 CHAR(30),
                                     col_3 INT,
                                     col_4 DATE NOT NULL,
                                     col_5 BOOLEAN,
                                     col_6 NCHAR(30),
                                     col_7 FLOAT
)
    PARTITION BY RANGE (col_4);

-- 创建分区,自动截断
CREATE TABLE partition_table_001_p1partition_table_001_p1partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001';

-- 删除表
DROP TABLE partition_table_001;