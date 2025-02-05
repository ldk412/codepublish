-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，验证支持的数据类型（字符类型）

-- 支持的字符类型 char
DROP TABLE IF EXISTS partition_list_tab_char;
CREATE TABLE partition_list_tab_char (
    p_id INT,
    p_name CHAR,
    p_age INT
)
PARTITION BY LIST (p_name);

-- 创建具体的分区
CREATE TABLE partition_list_tab_char_part1 PARTITION OF partition_list_tab_char
FOR VALUES IN ('A');

CREATE TABLE partition_list_tab_char_part2 PARTITION OF partition_list_tab_char
FOR VALUES IN ('z');

-- 支持的字符类型 varchar(n)
DROP TABLE IF EXISTS partition_list_tab_varchar;
CREATE TABLE partition_list_tab_varchar (
    p_id INT,
    p_name VARCHAR(10),
    p_age INT
)
PARTITION BY LIST (p_name);

-- 创建具体的分区
CREATE TABLE partition_list_tab_varchar_part1 PARTITION OF partition_list_tab_varchar
FOR VALUES IN ('abc');

CREATE TABLE partition_list_tab_varchar_part2 PARTITION OF partition_list_tab_varchar
FOR VALUES IN ('abcdef');

CREATE TABLE partition_list_tab_varchar_part3 PARTITION OF partition_list_tab_varchar
FOR VALUES IN ('abcdefghij');

-- 支持的字符类型 bpchar
DROP TABLE IF EXISTS partition_list_tab_bpchar;
CREATE TABLE partition_list_tab_bpchar (
    p_id INT,
    p_name BPCHAR,
    p_age INT
)
PARTITION BY LIST (p_name);

-- 创建具体的分区
CREATE TABLE partition_list_tab_bpchar_part1 PARTITION OF partition_list_tab_bpchar
FOR VALUES IN ('A');

CREATE TABLE partition_list_tab_bpchar_part2 PARTITION OF partition_list_tab_bpchar
FOR VALUES IN ('H');

CREATE TABLE partition_list_tab_bpchar_part3 PARTITION OF partition_list_tab_bpchar
FOR VALUES IN ('O');

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab_char;
DROP TABLE IF EXISTS partition_list_tab_varchar;
DROP TABLE IF EXISTS partition_list_tab_bpchar;
