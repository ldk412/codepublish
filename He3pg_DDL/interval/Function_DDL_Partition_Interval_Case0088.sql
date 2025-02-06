--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE修改表分区名称后,分区上索引名不会同步修改



-- 删除索引（如果存在）
DROP INDEX IF EXISTS mytbindex_001;

-- 删除表（如果存在）
DROP TABLE IF EXISTS mytb001;

-- 创建分区表
CREATE TABLE mytb001 (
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
CREATE TABLE mytb001_p1 PARTITION OF mytb001
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01');

CREATE TABLE mytb001_p2 PARTITION OF mytb001
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01');

CREATE TABLE mytb001_p3 PARTITION OF mytb001
    FOR VALUES FROM ('2020-04-01') TO ('2020-08-01');

-- 创建索引
CREATE INDEX mytbindex_001 ON mytb001 (col_4);

-- 插入数据
INSERT INTO mytb001 VALUES (1, 'aaa', 1, '2020-02-23', true, 'aaa', 1.1);
INSERT INTO mytb001 VALUES (2, 'bbb', 2, '2020-03-23', false, 'bbb', 2.2);
INSERT INTO mytb001 VALUES (3, 'ccc', 3, '2020-04-23', true, 'ccc', 3.3);
INSERT INTO mytb001 VALUES (4, 'ddd', 4, '2020-05-23', false, 'ddd', 4.4);
INSERT INTO mytb001 VALUES (5, 'eee', 5, '2020-06-23', true, 'eee', 5.5);
INSERT INTO mytb001 VALUES (6, 'fff', 6, '2020-07-23', false, 'fff', 6.6);

-- 查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'mytb001'
ORDER BY c.relname;

-- 查看索引信息
SELECT c.relname AS index_name
FROM pg_index i
         JOIN pg_class c ON i.indexrelid = c.oid
         JOIN pg_class t ON i.indrelid = t.oid
WHERE t.relname = 'mytb001'
ORDER BY c.relname;

-- 重命名分区
ALTER TABLE mytb001_p1 RENAME TO mytb001_p4;

-- 查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'mytb001'
ORDER BY c.relname;

-- 查看索引信息
SELECT c.relname AS index_name
FROM pg_index i
         JOIN pg_class c ON i.indexrelid = c.oid
         JOIN pg_class t ON i.indrelid = t.oid
WHERE t.relname = 'mytb001'
ORDER BY c.relname;

-- 删除索引和表
DROP INDEX IF EXISTS mytbindex_001;
DROP TABLE IF EXISTS mytb001;