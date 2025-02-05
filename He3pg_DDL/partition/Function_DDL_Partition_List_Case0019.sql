-- @owner: guochongtao
-- @testpoint: list分区表，不支持的功能 COMPRESSION，合理报错

--step1:创建list分区表 with (COMPRESSION=LOW)，expect失败
DROP TABLE IF EXISTS t_partition_list_0019;

CREATE TABLE t_partition_list_0019 (
    p_id    INT,
    p_name  VARCHAR,
    p_age   INT
) WITH (COMPRESSION=LOW)
PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0019_part_1 PARTITION OF t_partition_list_0019 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0019_part_2 PARTITION OF t_partition_list_0019 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0019_part_3 PARTITION OF t_partition_list_0019 FOR VALUES IN (30);

DROP TABLE IF EXISTS t_partition_list_0019;
