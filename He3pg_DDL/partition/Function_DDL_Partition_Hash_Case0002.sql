-- @owner: guochongtao
-- @testpoint: 创建普通hash分区表，验证分区键支持个数，多列合理报错

--分区键仅支持单列（1个）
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

-- 分区键指定多个列，合理报错
DROP TABLE IF EXISTS partition_hash_tab02;
-- 尝试使用多列作为分区键，PostgreSQL 会报错
CREATE TABLE partition_hash_tab02 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY HASH (p_id, p_name);

CREATE TABLE partition_hash_tab01_part11 PARTITION OF partition_hash_tab02
FOR VALUES FROM (MINVALUE, MINVALUE) TO (100, 'M');

CREATE TABLE partition_hash_tab01_part12 PARTITION OF partition_hash_tab02
FOR VALUES FROM (100, 'M') TO (200, 'Z');

CREATE TABLE partition_hash_tab01_part13 PARTITION OF partition_hash_tab02
FOR VALUES FROM (200, 'Z') TO (MAXVALUE, MAXVALUE);

-- 清理环境
DROP TABLE IF EXISTS partition_hash_tab01;
DROP TABLE IF EXISTS partition_hash_tab02 
