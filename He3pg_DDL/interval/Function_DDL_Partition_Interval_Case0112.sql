--@owner:huangwei
-- @testpoint: 分区,EXCHANGE PARTITION普通表中的数据满足指定分区的分区键范围，指定WITHOUT VALIDATION

-- 删除表（如果存在）
DROP TABLE IF EXISTS tb_p;
DROP TABLE IF EXISTS tb_c;

-- 删除表空间（如果存在）
DROP TABLESPACE IF EXISTS tsp_1;
DROP TABLESPACE IF EXISTS tsp_2;

-- 创建表空间
--ERROR: he3pg is not support user define tablespace yet
CREATE TABLESPACE tsp_1 LOCATION '/path/to/partition_table_space/tsp_1';
CREATE TABLESPACE tsp_2 LOCATION '/path/to/partition_table_space/tsp_2';

-- 创建分区表
CREATE TABLE tb_p (
                      c1 SMALLINT,
                      c2 CHAR(30),
                      c3 INT,
                      c4 DATE NOT NULL,
                      c5 BOOLEAN,
                      c6 NCHAR(30),
                      c7 FLOAT
)
    PARTITION BY RANGE (c4);

CREATE TABLE tb_p_p1 PARTITION OF tb_p
    FOR VALUES FROM (MINVALUE) TO ('2020-01-01');

-- 创建普通表
--ERROR: he3pg is not support user define tablespace yet
CREATE TABLE tb_c (
                      c1 SMALLINT,
                      c2 CHAR(30),
                      c3 INT,
                      c4 DATE NOT NULL,
                      c5 BOOLEAN,
                      c6 NCHAR(30),
                      c7 FLOAT
) TABLESPACE tsp_2;

-- 插入数据到分区表
INSERT INTO tb_p VALUES (1, 'aaa', 1, '2019-12-31', true, 'aaa', 1.1);

--ERROR: no partition of relation "tb_p" found for row
INSERT INTO tb_p VALUES (2, 'bbb', 2, '2020-01-01', false, 'bbb', 2.2);
INSERT INTO tb_p VALUES (3, 'ccc', 3, '2020-02-01', true, 'ccc', 3.3);

-- 插入数据到普通表
--ERROR: relation "tb_c" does not exist
INSERT INTO tb_c VALUES (2, 'ggg', 2, '2020-01-01', false, 'ggg', 2.2);

-- 查询分区表和普通表的数据
SELECT * FROM tb_p PARTITION (tb_p_p1) ORDER BY c4;

--ERROR: relation "tb_c" does not exist
SELECT * FROM tb_c;

-- 手动交换数据
-- 将分区表中的数据移动到临时表
CREATE TEMP TABLE temp_table AS SELECT * FROM tb_p PARTITION (tb_p_p1);

-- 删除分区表中的数据
DELETE FROM tb_p WHERE c4 < '2020-01-01';

-- 将普通表中的数据插入到分区表
--ERROR: relation "tb_c" does not exist
INSERT INTO tb_p SELECT * FROM tb_c;

-- 将临时表中的数据插入到普通表
--ERROR: relation "tb_c" does not exist
INSERT INTO tb_c SELECT * FROM temp_table;

-- 删除临时表
DROP TABLE temp_table;

-- 查询分区表和普通表的数据
SELECT * FROM tb_p PARTITION (tb_p_p1) ORDER BY c4;
--ERROR: relation "tb_c" does not exist
SELECT * FROM tb_c;

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'tb_p'
ORDER BY c.relname;

-- 删除表和表空间
DROP TABLE IF EXISTS tb_p;
DROP TABLE IF EXISTS tb_c;
DROP TABLESPACE IF EXISTS tsp_1;
DROP TABLESPACE IF EXISTS tsp_2;