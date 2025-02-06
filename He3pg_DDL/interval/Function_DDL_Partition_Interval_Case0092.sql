--@owner:huangwei
-- @testpoint: interval分区,ALTER TABLE MOVE PARTITION指定分区表的表空间，将分区移至其它表空间;he3pg is not support user define tablespace yet


-- 删除表（如果存在）
DROP TABLE IF EXISTS my_ptb;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS tsp001;
DROP TABLESPACE IF EXISTS tsp002;

-- 创建表空间
--ERROR: he3pg is not support user define tablespace yet
CREATE TABLESPACE tsp001 LOCATION '/path/to/tsp001';
CREATE TABLESPACE tsp002 LOCATION '/path/to/tsp002';

-- 创建分区表
CREATE TABLE my_ptb (
                        col_1 SMALLINT,
                        col_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
) TABLESPACE tsp001
PARTITION BY RANGE (col_4);

-- 创建分区
CREATE TABLE my_ptb_p1 PARTITION OF my_ptb
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01') TABLESPACE tsp001;

CREATE TABLE my_ptb_p2 PARTITION OF my_ptb
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01') TABLESPACE tsp001;

CREATE TABLE my_ptb_p3 PARTITION OF my_ptb
    FOR VALUES FROM ('2020-04-01') TO ('2020-05-01') TABLESPACE tsp001;

-- 插入数据
INSERT INTO my_ptb VALUES (1, 'aaa', 1, '2020-02-23', true, 'aaa', 1.1);
INSERT INTO my_ptb VALUES (2, 'bbb', 2, '2020-03-23', false, 'bbb', 2.2);
INSERT INTO my_ptb VALUES (3, 'ccc', 3, '2020-04-23', true, 'ccc', 3.3);
INSERT INTO my_ptb VALUES (4, 'ddd', 4, '2020-05-23', false, 'ddd', 4.4);
INSERT INTO my_ptb VALUES (5, 'eee', 5, '2020-06-23', true, 'eee', 5.5);

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb'
ORDER BY c.relname;

-- 将分区 my_ptb_p3 移动到表空间 tsp002
ALTER TABLE my_ptb_p3 SET TABLESPACE tsp002;

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb'
ORDER BY c.relname;


-- 删除表和表空间
DROP TABLE IF EXISTS my_ptb;
DROP TABLESPACE IF EXISTS tsp001;
DROP TABLESPACE IF EXISTS tsp002;