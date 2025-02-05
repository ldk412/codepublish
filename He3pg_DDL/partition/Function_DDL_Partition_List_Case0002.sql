-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，验证分区键支持个数，多列合理报错

--分区键仅支持单列（1个）
DROP TABLE IF EXISTS partition_list_tab01;
CREATE TABLE partition_list_tab01 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

CREATE TABLE partition_list_tab01_part1 PARTITION OF partition_list_tab01
FOR VALUES IN (10);

CREATE TABLE partition_list_tab01_part2 PARTITION OF partition_list_tab01
FOR VALUES IN (20);

CREATE TABLE partition_list_tab01_part3 PARTITION OF partition_list_tab01
FOR VALUES IN (30);

-- 分区键指定多个列，合理报错
DROP TABLE IF EXISTS partition_list_tab02;
CREATE TABLE partition_list_tab02 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id, p_name);

CREATE TABLE partition_list_tab02_part1 PARTITION OF partition_list_tab02
FOR VALUES IN (10);

CREATE TABLE partition_list_tab02_part2 PARTITION OF partition_list_tab02
FOR VALUES IN (20);

CREATE TABLE partition_list_tab02_part3 PARTITION OF partition_list_tab02
FOR VALUES IN (30);

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab01;
DROP TABLE IF EXISTS partition_list_tab02;