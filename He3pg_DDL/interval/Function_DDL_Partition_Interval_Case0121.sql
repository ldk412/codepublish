--@owner:huangwei
-- @testpoint: 分区,MERGE PARTITIONS不同表空间内多个预定义分区与扩展分区合并
-- he3pg is not support user define tablespace yet

-- 删除表（如果存在）
DROP TABLE IF EXISTS pt2;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS utsp1;
DROP TABLESPACE IF EXISTS utsp2;
DROP TABLESPACE IF EXISTS utsp3;
DROP TABLESPACE IF EXISTS utsp4;
DROP TABLESPACE IF EXISTS utsp5;
DROP TABLESPACE IF EXISTS utsp6;

-- 创建表空间
-- ERROR: he3pg is not support user define tablespace yet
CREATE TABLESPACE utsp1 LOCATION '/path/to/partition_table_space/utsp1';
CREATE TABLESPACE utsp2 LOCATION '/path/to/partition_table_space/utsp2';
CREATE TABLESPACE utsp3 LOCATION '/path/to/partition_table_space/utsp3';
CREATE TABLESPACE utsp4 LOCATION '/path/to/partition_table_space/utsp4';
CREATE TABLESPACE utsp5 LOCATION '/path/to/partition_table_space/utsp5';
CREATE TABLESPACE utsp6 LOCATION '/path/to/partition_table_space/utsp6';

-- 创建分区表
CREATE TABLE pt2 (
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
CREATE TABLE pt2_p1 PARTITION OF pt2
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01') TABLESPACE utsp4;

CREATE TABLE pt2_p2 PARTITION OF pt2
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01') TABLESPACE utsp5;

CREATE TABLE pt2_p3 PARTITION OF pt2
    FOR VALUES FROM ('2020-04-01') TO ('2020-05-01') TABLESPACE utsp6;

-- 插入数据
INSERT INTO pt2 VALUES (1, 'aaa', 1, '2020-02-23', true, 'aaa', 1.1);
INSERT INTO pt2 VALUES (2, 'bbb', 2, '2020-03-23', false, 'bbb', 2.2);
INSERT INTO pt2 VALUES (3, 'ccc', 3, '2020-04-23', true, 'ccc', 3.3);
INSERT INTO pt2 VALUES (4, 'ddd', 4, '2020-05-23', false, 'ddd', 4.4);
INSERT INTO pt2 VALUES (5, 'eee', 5, '2020-06-23', true, 'eee', 5.5);
INSERT INTO pt2 VALUES (6, 'fff', 6, '2020-07-23', false, 'fff', 6.6);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pt2'
ORDER BY c.relname;

-- 手动合并分区 pt2_p1 和 pt2_p2 到新分区 new1
CREATE TABLE new1 PARTITION OF pt2
    FOR VALUES FROM (MINVALUE) TO ('2020-04-01') TABLESPACE utsp1;

INSERT INTO new1
SELECT * FROM pt2_p1;

INSERT INTO new1
SELECT * FROM pt2_p2;

DROP TABLE pt2_p1;
DROP TABLE pt2_p2;

-- 手动合并分区 pt2_p3 和 sys_p1 到新分区 new2
CREATE TABLE new2 PARTITION OF pt2
    FOR VALUES FROM ('2020-04-01') TO ('2020-06-01') TABLESPACE utsp2;

INSERT INTO new2
SELECT * FROM pt2_p3;

-- 假设 sys_p1 是自动创建的分区，需要手动找到并删除
-- 这里假设 sys_p1 的名称为 pt2_p4
INSERT INTO new2
SELECT * FROM pt2_p4;

DROP TABLE pt2_p3;
DROP TABLE pt2_p4;

-- 手动合并分区 sys_p2 和 sys_p3 到新分区 new3
CREATE TABLE new3 PARTITION OF pt2
    FOR VALUES FROM ('2020-06-01') TO ('2020-08-01') TABLESPACE utsp3;

-- 假设 sys_p2 和 sys_p3 的名称分别为 pt2_p5 和 pt2_p6
INSERT INTO new3
SELECT * FROM pt2_p5;

INSERT INTO new3
SELECT * FROM pt2_p6;

DROP TABLE pt2_p5;
DROP TABLE pt2_p6;

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pt2'
ORDER BY c.relname;

-- 插入更多数据
INSERT INTO pt2 VALUES (8, 'fff', 8, '2020-03-15', false, 'fff', 8.8);
INSERT INTO pt2 VALUES (9, 'fff', 9, '2020-05-15', false, 'fff', 9.9);
INSERT INTO pt2 VALUES (10, 'fff', 10, '2020-08-15', false, 'fff', 9.9);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pt2'
ORDER BY c.relname;

-- 查看各分区中数据
SELECT * FROM pt2 PARTITION (new1) ORDER BY col_4;
SELECT * FROM pt2 PARTITION (new2) ORDER BY col_4;
SELECT * FROM pt2 PARTITION (new3) ORDER BY col_4;

-- 删除表和表空间
DROP TABLE IF EXISTS pt2;
DROP TABLESPACE IF EXISTS utsp1;
DROP TABLESPACE IF EXISTS utsp2;
DROP TABLESPACE IF EXISTS utsp3;
DROP TABLESPACE IF EXISTS utsp4;
DROP TABLESPACE IF EXISTS utsp5;
DROP TABLESPACE IF EXISTS utsp6;