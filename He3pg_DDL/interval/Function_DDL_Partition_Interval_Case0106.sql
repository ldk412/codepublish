--@owner:huangwei
-- @testpoint: 分区,EXCHANGE PARTITION分区表被置换的分区是自动扩展分区
--PostgreSQL 并不支持 ALTER TABLE EXCHANGE PARTITION 语法,通过手动交换数据来实现类似的效果


-- 删除表（如果存在）
DROP TABLE IF EXISTS pt1;
DROP TABLE IF EXISTS common_table1;

-- 创建分区表
CREATE TABLE pt1 (
                     col_1 SMALLINT,
                     col_2 CHAR(30),
                     col_3 INT,
                     col_4 DATE NOT NULL,
                     col_5 BOOLEAN,
                     col_6 NCHAR(30),
                     col_7 FLOAT
)
    PARTITION BY RANGE (col_4);


CREATE TABLE pt1_p1 PARTITION OF pt1
    FOR VALUES FROM (MINVALUE) TO ('2022-01-01');

-- 创建普通表
CREATE TABLE common_table1 (
                               col_1 SMALLINT,
                               col_2 CHAR(30),
                               col_3 INT,
                               col_4 DATE NOT NULL,
                               col_5 BOOLEAN,
                               col_6 NCHAR(30),
                               col_7 FLOAT
);

-- 插入数据
INSERT INTO pt1 VALUES (1, 'aaa', 1, '2021-12-31', true, 'aaa', 1.1);
INSERT INTO common_table1 VALUES (1, 'aaa', 1, '2019-12-15', true, 'aaa', 1.1);

-- 查询分区表和普通表的数据
SELECT * FROM pt1;
SELECT * FROM common_table1;

-- 查询分区信息

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

-- 手动交换数据
-- 将分区表中的数据移动到临时表
CREATE TEMP TABLE temp_table AS SELECT * FROM pt1 WHERE col_4 >= '2020-01-01';

-- 删除分区表中的数据
DELETE FROM pt1 WHERE col_4 >= '2020-01-01';

-- 将普通表中的数据插入到分区表
INSERT INTO pt1 SELECT * FROM common_table1;

-- 将临时表中的数据插入到普通表
INSERT INTO common_table1 SELECT * FROM temp_table;

-- 删除临时表
DROP TABLE temp_table;

-- 查询分区表和普通表的数据
SELECT * FROM pt1;
SELECT * FROM common_table1;

-- 删除表
DROP TABLE IF EXISTS pt1;
DROP TABLE IF EXISTS common_table1;