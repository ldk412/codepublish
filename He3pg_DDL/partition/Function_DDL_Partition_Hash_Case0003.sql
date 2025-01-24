-- @owner: guochongtao
-- @testpoint: 创建普通hash分区表，验证支持的数据类型（数值类型）


-- 支持的数值类型 int2
DROP TABLE IF EXISTS partition_hash_tab_int2;
CREATE TABLE partition_hash_tab_int2 (
    p_id INT2,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

CREATE TABLE partition_hash_tab_int2_part1 PARTITION OF partition_hash_tab_int2
FOR VALUES WITH (MODULUS 1, REMAINDER 0);

-- 支持的数值类型 int4
DROP TABLE IF EXISTS partition_hash_tab_int4;
CREATE TABLE partition_hash_tab_int4 (
    p_id INT4,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

CREATE TABLE partition_hash_tab_int4_part1 PARTITION OF partition_hash_tab_int4
FOR VALUES WITH (MODULUS 1, REMAINDER 0);

-- 支持的数值类型 int8
DROP TABLE IF EXISTS partition_hash_tab_int8;
CREATE TABLE partition_hash_tab_int8 (
    p_id INT8,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

CREATE TABLE partition_hash_tab_int8_part1 PARTITION OF partition_hash_tab_int8
FOR VALUES WITH (MODULUS 1, REMAINDER 0);

-- 支持的数值类型 numeric
DROP TABLE IF EXISTS partition_hash_tab_numeric;
CREATE TABLE partition_hash_tab_numeric (
    p_id NUMERIC(10, 3),
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id);

CREATE TABLE partition_hash_tab_numeric_part1 PARTITION OF partition_hash_tab_numeric
FOR VALUES WITH (MODULUS 1, REMAINDER 0);

-- 清理环境
DROP TABLE IF EXISTS partition_hash_tab_int2;
DROP TABLE IF EXISTS partition_hash_tab_int4;
DROP TABLE IF EXISTS partition_hash_tab_int8;
DROP TABLE IF EXISTS partition_hash_tab_numeric;

