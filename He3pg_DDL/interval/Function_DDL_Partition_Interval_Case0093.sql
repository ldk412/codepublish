--@owner:huangwei
-- @testpoint: interval分区,ALTER TABLE MOVE PARTITION将分区从STORE IN列表移至其它表空间
--pg不支持relative与指定maxsize
--he3pg is not support user define tablespace yet

-- 删除表（如果存在）
DROP TABLE IF EXISTS my_ptb1;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS mytsp1;
DROP TABLESPACE IF EXISTS mytsp2;
DROP TABLESPACE IF EXISTS mytsp3;

-- 创建表空间
--expect:pg不支持relative与指定maxsize
CREATE TABLESPACE mytsp1 LOCATION '/path/to/mytsp1';
CREATE TABLESPACE mytsp2 LOCATION '/path/to/mytsp2';
CREATE TABLESPACE mytsp3 LOCATION '/path/to/mytsp3';

-- 创建分区表
CREATE TABLE my_ptb1 (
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
CREATE TABLE my_ptb1_p1 PARTITION OF my_ptb1
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01') TABLESPACE mytsp1;

CREATE TABLE my_ptb1_p2 PARTITION OF my_ptb1
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01') TABLESPACE mytsp2;

-- 插入数据
INSERT INTO my_ptb1 VALUES (1, 'aaa', 1, '2020-02-23', true, 'aaa', 1.1);
INSERT INTO my_ptb1 VALUES (2, 'bbb', 2, '2020-03-23', false, 'bbb', 2.2);
INSERT INTO my_ptb1 VALUES (3, 'ccc', 3, '2020-04-23', true, 'ccc', 3.3);
INSERT INTO my_ptb1 VALUES (4, 'ddd', 4, '2020-05-23', false, 'ddd', 4.4);

-- 查询分区信息
SELECT c.relname AS partition_name,
       pg_get_expr(c.relpartkey, c.oid) AS boundaries,
       t.spcname AS spcname
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
         JOIN pg_tablespace t ON c.reltablespace = t.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

-- 将分区 my_ptb1_p1 移动到表空间 mytsp3
ALTER TABLE my_ptb1_p1 SET TABLESPACE mytsp3;

-- 将自动创建的分区移动到表空间 mytsp3
-- 注意：PostgreSQL 不支持直接移动自动创建的分区，需要手动移动每个分区
ALTER TABLE my_ptb1_p2 SET TABLESPACE mytsp3;

-- 查询分区信息
SELECT c.relname AS partition_name,
       pg_get_expr(c.relpartkey, c.oid) AS boundaries,
       t.spcname AS spcname
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
         JOIN pg_tablespace t ON c.reltablespace = t.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

-- 删除表和表空间
DROP TABLE IF EXISTS my_ptb1;
DROP TABLESPACE IF EXISTS mytsp1;
DROP TABLESPACE IF EXISTS mytsp2;
DROP TABLESPACE IF EXISTS mytsp3;