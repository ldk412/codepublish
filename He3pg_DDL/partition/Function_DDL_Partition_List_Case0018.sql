-- @owner: guochongtao
-- @testpoint: 创建分区表指定表空间为PG_GLOBAL,合理报错

--step1:创建list分区表， 指定表空间为PG_GLOBAL，expect失败
DROP TABLE IF EXISTS t_partition_list_0018;
CREATE TABLE t_partition_list_0018 (
    p_id    INT,
    p_name  VARCHAR,
    p_age   INT
)
TABLESPACE PG_GLOBAL
PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0018_p1 PARTITION OF t_partition_list_0018 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0018_p2 PARTITION OF t_partition_list_0018 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0018_p3 PARTITION OF t_partition_list_0018 FOR VALUES IN (30);

DROP TABLE IF EXISTS t_partition_list_0018;