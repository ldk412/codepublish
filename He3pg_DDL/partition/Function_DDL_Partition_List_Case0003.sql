-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，验证分区键值数量，合理报错

--分区键值数量为0，合理报错
DROP TABLE IF EXISTS partition_list_tab01;
CREATE TABLE partition_list_tab01 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab01_part1 PARTITION OF partition_list_tab01
FOR VALUES IN ();

-- 分区键值数量小于64
DROP TABLE IF EXISTS partition_list_tab02;
CREATE TABLE partition_list_tab02 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab02_part1 PARTITION OF partition_list_tab02
FOR VALUES IN (10, 20, 30);

CREATE TABLE partition_list_tab02_part2 PARTITION OF partition_list_tab02
FOR VALUES IN (40, 50, 60, 70, 80, 90, 100);

CREATE TABLE partition_list_tab02_part3 PARTITION OF partition_list_tab02
FOR VALUES IN (200, 300, 400, 500, 600, 700, 800, 900, 1000, 2000);

-- 分区键值数量为64
DROP TABLE IF EXISTS partition_list_tab03;
CREATE TABLE partition_list_tab03 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab03_part1 PARTITION OF partition_list_tab03
FOR VALUES IN (
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60,
    61, 62, 63, 64
);

-- 分区键值数量为65
DROP TABLE IF EXISTS partition_list_tab04;
CREATE TABLE partition_list_tab04 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab04_part1 PARTITION OF partition_list_tab04
FOR VALUES IN (
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
    41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60,
    61, 62, 63, 64, 65
);

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab01;
DROP TABLE IF EXISTS partition_list_tab02;
DROP TABLE IF EXISTS partition_list_tab03;
DROP TABLE IF EXISTS partition_list_tab04;

