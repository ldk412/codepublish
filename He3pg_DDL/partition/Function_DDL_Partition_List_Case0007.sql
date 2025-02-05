-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，验证不支持的数据类型，合理报错

--支持的数据类型：float
DROP TABLE IF EXISTS partition_list_tab_t1;
CREATE TABLE partition_list_tab_t1 (
    p_id FLOAT,
    p_name CHAR
)
PARTITION BY LIST (p_id);

CREATE TABLE partition_list_tab_t1_part1 PARTITION OF partition_list_tab_t1
FOR VALUES IN (0.1);

CREATE TABLE partition_list_tab_t1_part2 PARTITION OF partition_list_tab_t1
FOR VALUES IN (0.5);

-- 支持的数据类型：bool
DROP TABLE IF EXISTS partition_list_tab_t2;
CREATE TABLE partition_list_tab_t2 (
    p_id INT,
    p_name CHAR,
    p_status BOOL
)
PARTITION BY LIST (p_status);

CREATE TABLE partition_list_tab_t2_part1 PARTITION OF partition_list_tab_t2
FOR VALUES IN (true);

CREATE TABLE partition_list_tab_t2_part2 PARTITION OF partition_list_tab_t2
FOR VALUES IN (false);

-- 支持的数据类型：二进制类型
DROP TABLE IF EXISTS partition_list_tab_t3;
CREATE TABLE partition_list_tab_t3 (
    p_id BYTEA,
    p_name CHAR,
    p_date DATE
)
PARTITION BY LIST (p_id);

CREATE TABLE partition_list_tab_t3_part1 PARTITION OF partition_list_tab_t3
FOR VALUES IN (DECODE('AAAABBBB', 'hex'));

CREATE TABLE partition_list_tab_t3_part2 PARTITION OF partition_list_tab_t3
FOR VALUES IN (DECODE('CCCCDDDD', 'hex'));

CREATE TABLE partition_list_tab_t3_part3 PARTITION OF partition_list_tab_t3
FOR VALUES IN (DECODE('EEEEFFFF', 'hex'));

CREATE TABLE partition_list_tab_t3_part4 PARTITION OF partition_list_tab_t3
FOR VALUES IN (DECODE('ABCDEFEF', 'hex'));

CREATE TABLE partition_list_tab_t3_part5 PARTITION OF partition_list_tab_t3
FOR VALUES IN (DECODE('CDCDCDCD', 'hex'));

-- 不支持的数据类型：几何类型
DROP TABLE IF EXISTS partition_list_tab_t4;
CREATE TABLE partition_list_tab_t4 (
    p_id INT,
    p_name CHAR,
    p_dir POINT
)
PARTITION BY LIST (p_dir);

CREATE TABLE partition_list_tab_t4_part1 PARTITION OF partition_list_tab_t4
FOR VALUES IN (POINT(0, 0));

CREATE TABLE partition_list_tab_t4_part2 PARTITION OF partition_list_tab_t4
FOR VALUES IN (POINT(1, 1));

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab_t1;
DROP TABLE IF EXISTS partition_list_tab_t2;
DROP TABLE IF EXISTS partition_list_tab_t3;
DROP TABLE IF EXISTS partition_list_tab_t4;