-- @owner: guochongtao
-- @testpoint: 创建普通hash分区表，验证支持的数据类型（时间日期类型）

-- 支持的时间日期类型 timestamp without time zone
DROP TABLE IF EXISTS partition_hash_tab_t1;
CREATE TABLE partition_hash_tab_t1 (
    p_id INT,
    p_name CHAR(10),
    p_date TIMESTAMP WITHOUT TIME ZONE
)
PARTITION BY HASH (p_date);

CREATE TABLE partition_hash_tab_t1_part1 PARTITION OF partition_hash_tab_t1
FOR VALUES WITH (MODULUS 2, REMAINDER 0);

CREATE TABLE partition_hash_tab_t1_part2 PARTITION OF partition_hash_tab_t1
FOR VALUES WITH (MODULUS 2, REMAINDER 1);

-- 支持的时间日期类型 timestamp with time zone
DROP TABLE IF EXISTS partition_hash_tab_t2;
CREATE TABLE partition_hash_tab_t2 (
    p_id INT,
    p_name CHAR(10),
    p_date TIMESTAMP WITH TIME ZONE
)
PARTITION BY HASH (p_date);

CREATE TABLE partition_hash_tab_t2_part1 PARTITION OF partition_hash_tab_t2
FOR VALUES WITH (MODULUS 3, REMAINDER 0);

CREATE TABLE partition_hash_tab_t2_part2 PARTITION OF partition_hash_tab_t2
FOR VALUES WITH (MODULUS 3, REMAINDER 1);

CREATE TABLE partition_hash_tab_t2_part3 PARTITION OF partition_hash_tab_t2
FOR VALUES WITH (MODULUS 3, REMAINDER 2);

-- 支持的时间日期类型 date
DROP TABLE IF EXISTS partition_hash_tab_t3;
CREATE TABLE partition_hash_tab_t3 (
    p_id INT,
    p_name CHAR(10),
    p_date DATE
)
PARTITION BY HASH (p_date);

CREATE TABLE partition_hash_tab_t3_part1 PARTITION OF partition_hash_tab_t3
FOR VALUES WITH (MODULUS 5, REMAINDER 0);

CREATE TABLE partition_hash_tab_t3_part2 PARTITION OF partition_hash_tab_t3
FOR VALUES WITH (MODULUS 5, REMAINDER 1);

CREATE TABLE partition_hash_tab_t3_part3 PARTITION OF partition_hash_tab_t3
FOR VALUES WITH (MODULUS 5, REMAINDER 2);

CREATE TABLE partition_hash_tab_t3_part4 PARTITION OF partition_hash_tab_t3
FOR VALUES WITH (MODULUS 5, REMAINDER 3);

CREATE TABLE partition_hash_tab_t3_part5 PARTITION OF partition_hash_tab_t3
FOR VALUES WITH (MODULUS 5, REMAINDER 4);

-- 清理环境
DROP TABLE IF EXISTS partition_hash_tab_t1 CASCADE;
DROP TABLE IF EXISTS partition_hash_tab_t2 CASCADE;
DROP TABLE IF EXISTS partition_hash_tab_t3 CASCADE;