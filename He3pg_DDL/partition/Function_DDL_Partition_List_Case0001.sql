-- @owner: guochongtao
-- @testpoint: 结合不同表类型，创建list分区表，不支持的表类型合理报错
-- 普通行存 list 分区表
DROP TABLE IF EXISTS partition_list_tab01;
CREATE TABLE partition_list_tab01 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE partition_list_tab01_part1 PARTITION OF partition_list_tab01
FOR VALUES IN (10);

CREATE TABLE partition_list_tab01_part2 PARTITION OF partition_list_tab01
FOR VALUES IN (20);

CREATE TABLE partition_list_tab01_part3 PARTITION OF partition_list_tab01
FOR VALUES IN (30);

-- 普通列存 list 分区表，不支持合理报错
DROP TABLE IF EXISTS partition_list_tab02;
CREATE TABLE partition_list_tab02 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
WITH (orientation = column)
PARTITION BY LIST (p_id);

CREATE TABLE partition_list_tab02_part1 PARTITION OF partition_list_tab02
FOR VALUES IN (10);

CREATE TABLE partition_list_tab02_part2 PARTITION OF partition_list_tab02
FOR VALUES IN (20);

CREATE TABLE partition_list_tab02_part3 PARTITION OF partition_list_tab02
FOR VALUES IN (30);

-- 本地临时行存 list 分区表，不支持合理报错
DROP TABLE IF EXISTS partition_list_tab03;
-- PostgreSQL 不支持本地临时表的分区，因此会报错
CREATE LOCAL TEMPORARY TABLE partition_list_tab03 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

CREATE TABLE partition_list_tab03_part1 PARTITION OF partition_list_tab03
FOR VALUES IN (10);

CREATE TABLE partition_list_tab03_part2 PARTITION OF partition_list_tab03
FOR VALUES IN (20);

CREATE TABLE partition_list_tab03_part3 PARTITION OF partition_list_tab03
FOR VALUES IN (30);

-- 全局临时行存 list 分区表，不支持合理报错
DROP TABLE IF EXISTS partition_list_tab04;
-- PostgreSQL 不支持全局临时表的分区，因此会报错
CREATE GLOBAL TEMPORARY TABLE partition_list_tab04 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

CREATE TABLE partition_list_tab04_part1 PARTITION OF partition_list_tab04
FOR VALUES IN (10);

CREATE TABLE partition_list_tab04_part2 PARTITION OF partition_list_tab04
FOR VALUES IN (20);

CREATE TABLE partition_list_tab04_part3 PARTITION OF partition_list_tab04
FOR VALUES IN (30);

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab01;
DROP TABLE IF EXISTS partition_list_tab02;
DROP TABLE IF EXISTS partition_list_tab03;
DROP TABLE IF EXISTS partition_list_tab04;
