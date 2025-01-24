-- @owner: guochongtao
-- @testpoint: 创建普通hash分区表，验证支持的数据类型（字符类型）

-- 支持的字符类型 char
DROP TABLE IF EXISTS partition_hash_tab_char;
CREATE TABLE partition_hash_tab_char (
    p_id INT,
    p_name CHAR(10),  -- 定义为固定长度的字符类型
    p_age INT
)
PARTITION BY HASH (p_name);

CREATE TABLE partition_hash_tab_char_part1 PARTITION OF partition_hash_tab_char
FOR VALUES WITH (MODULUS 2, REMAINDER 0);

CREATE TABLE partition_hash_tab_char_part2 PARTITION OF partition_hash_tab_char
FOR VALUES WITH (MODULUS 2, REMAINDER 1);

-- 支持的字符类型 varchar(n)
DROP TABLE IF EXISTS partition_hash_tab_varchar;
CREATE TABLE partition_hash_tab_varchar (
    p_id INT,
    p_name VARCHAR(10),  -- 定义为可变长度的字符类型
    p_age INT
)
PARTITION BY HASH (p_name);

CREATE TABLE partition_hash_tab_varchar_part1 PARTITION OF partition_hash_tab_varchar
FOR VALUES WITH (MODULUS 3, REMAINDER 0);

CREATE TABLE partition_hash_tab_varchar_part2 PARTITION OF partition_hash_tab_varchar
FOR VALUES WITH (MODULUS 3, REMAINDER 1);

CREATE TABLE partition_hash_tab_varchar_part3 PARTITION OF partition_hash_tab_varchar
FOR VALUES WITH (MODULUS 3, REMAINDER 2);

-- 支持的字符类型 text
DROP TABLE IF EXISTS partition_hash_tab_text;
CREATE TABLE partition_hash_tab_text (
    p_id INT,
    p_name TEXT, 
    p_age INT
)
PARTITION BY HASH (p_name);

CREATE TABLE partition_hash_tab_text_part1 PARTITION OF partition_hash_tab_text
FOR VALUES WITH (MODULUS 3, REMAINDER 0);

CREATE TABLE partition_hash_tab_text_part2 PARTITION OF partition_hash_tab_text
FOR VALUES WITH (MODULUS 3, REMAINDER 1);

CREATE TABLE partition_hash_tab_text_part3 PARTITION OF partition_hash_tab_text
FOR VALUES WITH (MODULUS 3, REMAINDER 2);

-- 支持的字符类型 bpchar
DROP TABLE IF EXISTS partition_hash_tab_bpchar;
CREATE TABLE partition_hash_tab_bpchar (
    p_id INT,
    p_name BPCHAR(10),  -- 定义为空白填充的固定长度字符类型
    p_age INT
)
PARTITION BY HASH (p_name);

CREATE TABLE partition_hash_tab_bpchar_part1 PARTITION OF partition_hash_tab_bpchar
FOR VALUES WITH (MODULUS 3, REMAINDER 0);

CREATE TABLE partition_hash_tab_bpchar_part2 PARTITION OF partition_hash_tab_bpchar
FOR VALUES WITH (MODULUS 3, REMAINDER 1);

CREATE TABLE partition_hash_tab_bpchar_part3 PARTITION OF partition_hash_tab_bpchar
FOR VALUES WITH (MODULUS 3, REMAINDER 2);

-- 清理环境
DROP TABLE IF EXISTS partition_hash_tab_char CASCADE;
DROP TABLE IF EXISTS partition_hash_tab_varchar CASCADE;
DROP TABLE IF EXISTS partition_hash_tab_text CASCADE;
DROP TABLE IF EXISTS partition_hash_tab_bpchar CASCADE;