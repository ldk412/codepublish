-- @owner: guochongtao
-- @testpoint: list分区表，不支持的功能 MAX_BATCHROW，合理报错

--step1:创建分区表(with MAX_BATCHROW=10000）expect失败
DROP TABLE IF EXISTS t_partition_list_0028;

-- 创建分区表
CREATE TABLE t_partition_list_0028 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)WITH (MAX_BATCHROW = 10000)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0028_part_1 PARTITION OF t_partition_list_0028 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0028_part_2 PARTITION OF t_partition_list_0028 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0028_part_3 PARTITION OF t_partition_list_0028 FOR VALUES IN (30);

--step2: 清理环境，expect成功
DROP TABLE IF EXISTS t_partition_list_0028;

