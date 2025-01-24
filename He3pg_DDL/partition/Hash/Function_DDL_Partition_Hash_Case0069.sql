-- @testpoint: Hash分区表结合关键字COMPRESS 合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：合理报错
drop table if exists t_partition_hash_0069_01;
-- 创建主表（分区表）
create table t_partition_hash_0069_01
(
    id   int,
    name varchar(100),
    age  int
) compress partition by hash (id);
-- 按 id 字段哈希分区

-- 创建分区 p1
create table p1 partition of t_partition_hash_0069_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table p2 partition of t_partition_hash_0069_01 for values with (modulus 2, remainder 1);
