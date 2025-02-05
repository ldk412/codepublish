-- @owner: guochongtao
-- @testpoint: List分区表结合（DEFERRABLE )

--step1:创建list分区表deferrable initially immediate;expect:成功
DROP TABLE IF EXISTS t_partition_list_0060_01;

-- 创建分区表
CREATE TABLE t_partition_list_0060_01 (
    id    INT PRIMARY KEY DEFERRABLE INITIALLY DEFERRED,
    name  VARCHAR(20)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0060_01_p1 PARTITION OF t_partition_list_0060_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0060_01_p2 PARTITION OF t_partition_list_0060_01 FOR VALUES IN (20);

-- step2: 创建list分区表deferrable initially immediate; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0060_02;

-- 创建分区表
CREATE TABLE t_partition_list_0060_02 (
    id    INT PRIMARY KEY DEFERRABLE INITIALLY IMMEDIATE,
    name  VARCHAR(20)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0060_02_p1 PARTITION OF t_partition_list_0060_02 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0060_02_p2 PARTITION OF t_partition_list_0060_02 FOR VALUES IN (20);

--step3:清理环境 
DROP TABLE IF EXISTS t_partition_list_0060_01;
DROP TABLE IF EXISTS t_partition_list_0060_02;