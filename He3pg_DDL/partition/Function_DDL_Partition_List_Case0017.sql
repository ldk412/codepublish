-- @owner: guochongtao
-- @testpoint: list分区表，不支持的功能合成分区，合理报错

-- Step 1: 创建 list 分区表; expect:成功
DROP TABLE IF EXISTS t_partition_list_0017;
CREATE TABLE t_partition_list_0017 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0017_p1 PARTITION OF t_partition_list_0017
FOR VALUES IN (10);

CREATE TABLE t_partition_list_0017_p2 PARTITION OF t_partition_list_0017
FOR VALUES IN (20);

CREATE TABLE t_partition_list_0017_p3 PARTITION OF t_partition_list_0017
FOR VALUES IN (30);

-- Step 2: 合并分区，expect:失败
ALTER TABLE t_partition_list_0017 MERGE PARTITIONS t_partition_list_0017_p1, t_partition_list_0017_p2 INTO PARTITION CREATE TABLE t_partition_list_0017_p3 PARTITION OF t_partition_list_0017
;

-- Step 3: 清理环境，expect:成功
DROP TABLE IF EXISTS t_partition_list_0017;