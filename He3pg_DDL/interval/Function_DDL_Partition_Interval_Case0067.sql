--@owner:huangwei
-- @testpoint: 分区,DISABLE ROW MOVEMENT,更新数据落在原分区

-- 删除表（如果存在）
DROP TABLE IF EXISTS table1;

-- 创建分区表
CREATE TABLE table1 (
                        COL_1 SMALLINT,
                        COL_2 CHAR(30),
                        col_3 INT,
                        col_4 DATE NOT NULL,
                        col_5 BOOLEAN,
                        col_6 NCHAR(30),
                        col_7 FLOAT
)
    PARTITION BY RANGE (col_4);

-- 创建分区
CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM (MINVALUE) TO ('2020-01-01');

-- 插入数据
INSERT INTO table1 VALUES (1, 'aaa', 1, '2019-12-31', true, 'aaa', 1.1);

--ERROR: no partition of relation "table1" found for row
INSERT INTO table1 VALUES (2, 'bbb', 2, '2020-01-01', false, 'bbb', 2.2);
INSERT INTO table1 VALUES (3, 'ccc', 3, '2020-02-01', true, 'ccc', 3.3);
INSERT INTO table1 VALUES (4, 'ddd', 4, '2020-03-01', false, 'ddd', 4.4);
INSERT INTO table1 VALUES (5, 'eee', 5, '2020-04-01', true, 'eee', 5.5);

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'table1'
ORDER BY c.relname;

-- 查询分区数据
SELECT * FROM table1_p1 ORDER BY col_4;

-- 更新数据落在原分区
UPDATE table1 SET col_4 = '2020-01-05' WHERE col_4 = '2020-01-01';

-- 查询分区数据
SELECT * FROM table1_p1 ORDER BY col_4;

-- 删除表
DROP TABLE IF EXISTS table1;