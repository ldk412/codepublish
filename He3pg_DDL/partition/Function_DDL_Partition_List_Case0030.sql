-- @owner: guochongtao
-- @testpoint: 创建list分区表不支持的功能PARTIAL_CLUSTER_ROWS=30000合理报错

--step1:创建分区表with (PARTIAL_CLUSTER_ROWS=30000),expect失败
DROP TABLE IF EXISTS t_partition_list_0030;

CREATE TABLE t_partition_list_0030 (
    p_id int,
    p_name varchar,
    p_age int
) WITH (PARTIAL_CLUSTER_ROWS=30000)
PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0030_part_1 PARTITION OF t_partition_list_0030 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0030_part_2 PARTITION OF t_partition_list_0030 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0030_part_3 PARTITION OF t_partition_list_0030 FOR VALUES IN (30);

--step2: 清理环境
DROP TABLE IF EXISTS t_partition_list_0030;


