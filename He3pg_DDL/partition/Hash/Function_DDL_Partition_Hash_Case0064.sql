-- @testpoint: Hash分区表结合 with 子句（COMPRESSION=YES）合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：合理报错
drop table if exists t_partition_hash_0064_01;
-- 创建主表，指定哈希分区方式
create table t_partition_hash_0064_01
(
    id           INTEGER,
    use_filename VARCHAR(20)
) partition by hash (id);

-- 创建分区 p1
create table t_partition_hash_0064_01_p1 partition of t_partition_hash_0064_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table t_partition_hash_0064_01_p2 partition of t_partition_hash_0064_01 for values with (modulus 2, remainder 1);
