--@owner:huangwei
-- @testpoint: interval分区,EXCHANGE PARTITION交换后普通表和分区的表空间信息同时被置换


-- 删除表（如果存在）
DROP TABLE IF EXISTS par_tb;
DROP TABLE IF EXISTS com_tb;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS mytsp111;
DROP TABLESPACE IF EXISTS mytsp222;

-- 创建表空间
--ERROR: he3pg is not support user define tablespace yet
CREATE TABLESPACE mytsp111 LOCATION '/path/to/partition_table_space/mytsp111';
CREATE TABLESPACE mytsp222 LOCATION '/path/to/partition_table_space/mytsp222';

-- 创建分区表
CREATE TABLE par_tb (
                        col_1 SMALLINT,
                        col_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE NOT NULL,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
)
    PARTITION BY RANGE (col_4) ;

--ERROR: tablespace "mytsp111" does not exist
CREATE TABLE par_tb_p1 PARTITION OF par_tb
    FOR VALUES FROM (MINVALUE) TO ('2022-01-01')TABLESPACE mytsp111;


-- 创建普通表
--ERROR: tablespace "mytsp222" does not exist
CREATE TABLE com_tb (
                        col_1 SMALLINT,
                        col_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE NOT NULL,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
) TABLESPACE mytsp222;

-- 插入数据
--ERROR: no partition of relation "par_tb" found for row
INSERT INTO par_tb VALUES (1, 'aaa', 1, '2019-12-31', true, 'aaa', 1.1);
INSERT INTO com_tb VALUES (1, 'aaa', 1, '2019-12-15', true, 'aaa', 1.1);

-- 查询交换前表空间
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'par_tb'
ORDER BY c.relname;
SELECT pg_tablespace.spcname
FROM pg_tablespace
WHERE spcname = 'mytsp111';

-- 查询分区数据
--ERROR: relation "com_tb" does not exist
SELECT * FROM par_tb PARTITION (par_tb_p1) ORDER BY col_4;
SELECT * FROM com_tb;

-- 手动交换数据
-- 将分区表中的数据移动到临时表
CREATE TEMP TABLE temp_table AS SELECT * FROM par_tb WHERE col_4 < '2020-01-01';

-- 删除分区表中的数据
DELETE FROM par_tb WHERE col_4 < '2020-01-01';

-- 将普通表中的数据插入到分区表
--ERROR: relation "com_tb" does not exist
INSERT INTO par_tb SELECT * FROM com_tb;

-- 将临时表中的数据插入到普通表
--ERROR: relation "com_tb" does not exist
INSERT INTO com_tb SELECT * FROM temp_table;

-- 删除临时表
DROP TABLE temp_table;

-- 查询分区数据
SELECT * FROM par_tb PARTITION (par_tb_p1) ORDER BY col_4;
--ERROR: relation "com_tb" does not exist
SELECT * FROM com_tb;

-- 查询交换后表空间
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'par_tb'
ORDER BY c.relname;
SELECT pg_tablespace.spcname
FROM pg_tablespace
WHERE spcname = 'mytsp111';

-- 删除表
DROP TABLE IF EXISTS par_tb;
DROP TABLE IF EXISTS com_tb;
DROP TABLESPACE IF EXISTS mytsp111;
DROP TABLESPACE IF EXISTS mytsp222;