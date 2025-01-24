-- @owner: guochongtao
-- @testpoint: 结合不同表类型，创建hash分区表，不支持的表类型合理报错

--普通行存hash分区表
DROP TABLE IF EXISTS partition_hash_tab01;
CREATE TABLE partition_hash_tab01 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

-- 创建具体的分区
CREATE TABLE partition_hash_tab01_part1 PARTITION OF partition_hash_tab01 FOR VALUES WITH (MODULUS 3, REMAINDER 0);
CREATE TABLE partition_hash_tab01_part2 PARTITION OF partition_hash_tab01 FOR VALUES WITH (MODULUS 3, REMAINDER 1);
CREATE TABLE partition_hash_tab01_part3 PARTITION OF partition_hash_tab01 FOR VALUES WITH (MODULUS 3, REMAINDER 2);

-- 普通列存 hash 分区表，不支持合理报错
DROP TABLE IF EXISTS partition_hash_tab02;
-- PostgreSQL 不支持列存储分区表，因此会报错
CREATE TABLE partition_hash_tab02 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
WITH (orientation = column)
PARTITION BY HASH (p_id);

DROP TABLE IF EXISTS partition_hash_tab03;

CREATE LOCAL TEMPORARY TABLE partition_hash_tab03 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);


DROP TABLE IF EXISTS partition_hash_tab04;

CREATE GLOBAL TEMPORARY TABLE partition_hash_tab04 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

-- 清理环境
DROP TABLE IF EXISTS partition_hash_tab01;
DROP TABLE IF EXISTS partition_hash_tab02;
DROP TABLE IF EXISTS partition_hash_tab03;
DROP TABLE IF EXISTS partition_hash_tab04;

