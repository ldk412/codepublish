-- @owner: guochongtao
-- @testpoint: 创建list分区表不支持的功能DELTAROW_THRESHOLD合理报错

--step1:创建分区表with (DELTAROW_THRESHOLD = 555)expect失败
DROP TABLE IF EXISTS t_partition_list_0029;

CREATE TABLE t_partition_list_0029 (
    p_id int,
    p_name varchar,
    p_age int
) WITH (DELTAROW_THRESHOLD = 555)
PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0029_part_1 PARTITION OF t_partition_list_0029 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0029_part_2 PARTITION OF t_partition_list_0029 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0029_part_3 PARTITION OF t_partition_list_0029 FOR VALUES IN (30);

--step2: 清理环境，expect成功
DROP TABLE IF EXISTS t_partition_list_0029;
