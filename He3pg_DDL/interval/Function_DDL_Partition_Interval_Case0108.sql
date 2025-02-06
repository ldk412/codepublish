--@owner:huangwei
-- @testpoint: 分区,EXCHANGE PARTITION普通表中的数据不满足指定分区的分区键范围，不指定VALIDATION参数，合理报错
-- 删除表（如果存在）
DROP TABLE IF EXISTS par_tb;
DROP TABLE IF EXISTS com_tb;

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
    PARTITION BY RANGE (col_4);

-- 创建分区
CREATE TABLE par_tb_p1 PARTITION OF par_tb
    FOR VALUES FROM (MINVALUE) TO ('2022-01-01');

-- 创建普通表
CREATE TABLE com_tb (
                        col_1 SMALLINT,
                        col_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE NOT NULL,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
);

-- 插入数据
INSERT INTO par_tb VALUES (1, 'aaa', 1, '2019-12-31', true, 'aaa', 1.1);
INSERT INTO com_tb VALUES (1, 'aaa', 1, '2022-12-15', true, 'aaa', 1.1);
INSERT INTO com_tb VALUES (1, 'aaa', 1, '2018-12-15', true, 'aaa', 1.1);

-- 查询分区表和普通表的数据
SELECT * FROM par_tb_p1 ORDER BY col_4;
SELECT * FROM com_tb;

-- 手动交换数据
-- 将分区表中的数据移动到临时表
DROP TABLE IF EXISTS temp_table;
CREATE TEMP TABLE temp_table AS SELECT * FROM par_tb_p1;

-- 删除分区表中的数据
DELETE FROM par_tb WHERE col_4 < '2022-01-01';

-- 将普通表中的数据插入到分区表
--Partition key of the failing row contains (col_4) = (2022-12-15).
INSERT INTO par_tb SELECT * FROM com_tb;

-- 将临时表中的数据插入到普通表
INSERT INTO com_tb SELECT * FROM temp_table;

-- 删除临时表
DROP TABLE temp_table;

-- 查询分区表和普通表的数据
SELECT * FROM par_tb_p1 ORDER BY col_4;
SELECT * FROM com_tb;

-- 删除表
DROP TABLE IF EXISTS par_tb;
DROP TABLE IF EXISTS com_tb;
DROP TABLE IF EXISTS temp_table;