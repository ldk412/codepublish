--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE修改表分区名称，包括预定义分区和扩展分区，查询旧分区信息时合理报错


-- 删除表（如果存在）
DROP TABLE IF EXISTS table8;

-- 创建分区表
CREATE TABLE table8 (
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
CREATE TABLE table8_p1 PARTITION OF table8
    FOR VALUES FROM (MINVALUE) TO ('2024-05-01');

-- 插入数据
INSERT INTO table8 VALUES (1, 'aaa', 1, '2019-02-28', true, 'aaa', 1.1);  -- table8_p1
INSERT INTO table8 VALUES (2, 'bbb', 2, '2020-02-28', false, 'bbb', 2.2); -- table8_p1
INSERT INTO table8 VALUES (3, 'ccc', 3, '2020-02-29', true, 'ccc', 3.3);  -- sys_p1
INSERT INTO table8 VALUES (4, 'ddd', 4, '2021-02-28', false, 'ddd', 4.4);  -- sys_p2
INSERT INTO table8 VALUES (5, 'eee', 5, '2022-02-28', true, 'eee', 5.5);    -- sys_p3
INSERT INTO table8 VALUES (6, 'fff', 6, '2023-02-28', false, 'fff', 6.6);  -- sys_p4
INSERT INTO table8 VALUES (7, 'fff', 7, '2024-02-29', false, 'fff', 6.6);  -- sys_p5

-- 查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'table8'
ORDER BY c.relname;

-- 查看各分区中数据
SELECT * FROM table8_p1 ORDER BY col_4;

-- 普通分区
ALTER TABLE table8_p1 RENAME TO new_name1;

-- 扩展分区
-- PostgreSQL 不支持直接重命名扩展分区，需要手动重命名
ALTER TABLE table8 RENAME CONSTRAINT table8_p1 TO new_name2;
ALTER TABLE table8 RENAME CONSTRAINT table8_p2 TO new_name3;

-- 查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'table8'
ORDER BY c.relname;

-- 插入更多数据
INSERT INTO table8 VALUES (8, 'fff', 8, '2023-03-01', false, 'fff', 6.6);

-- 查看各分区中数据
SELECT * FROM new_name1 ORDER BY col_4;

--expect:不存在
SELECT * FROM table8_p2 ORDER BY col_4;
SELECT * FROM table8_p3 ORDER BY col_4;
SELECT * FROM table8_p4 ORDER BY col_4;
SELECT * FROM table8_p5 ORDER BY col_4;

-- 删除表
DROP TABLE IF EXISTS table8;