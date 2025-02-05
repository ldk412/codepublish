-- @owner: guochongtao
-- @testpoint: 分区个数为1时删除分区，合理报错

--step1:创建list分区表，分区个数为1个，expect成功
DROP TABLE IF EXISTS t_partition_list_0021;
CREATE TABLE t_partition_list_0021 (
    p_id int,
    p_name varchar,
    p_age int
)
PARTITION BY LIST (p_id);

-- 创建唯一分区
CREATE TABLE t_partition_list_0021_p1 PARTITION OF t_partition_list_0021 FOR VALUES IN (10);

--step2: 删除唯一分区,expect失败
ALTER TABLE t_partition_list_0021 DROP PARTITION p1;

--step3: 清理环境，expect成功
DROP TABLE IF EXISTS t_partition_list_0021;

