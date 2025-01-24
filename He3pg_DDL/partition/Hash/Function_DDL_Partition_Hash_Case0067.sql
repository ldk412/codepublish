-- @testpoint: Hash分区表结合 with 子句（FILLFACTOR）无效值 合理报错
-- @owner: fanfada

--step1：创建hash分区表 expect：fillfactor为无效值合理报错
drop table if exists t_partition_hash_0067_01;
-- 创建分区表
create table t_partition_hash_0067_01
(
    id           serial,
    use_filename varchar(20),
    filename     varchar(255),
    text         varchar(2000)
) with (fillfactor = 90) -- 使用 PostgreSQL 的 fillfactor 设置
    partition by hash (id);
-- 按 id 字段进行哈希分区

-- 创建两个分区
create table p1 partition of t_partition_hash_0067_01 for values with (modulus 2, remainder 0);
create table p2 partition of t_partition_hash_0067_01 for values with (modulus 2, remainder 1);


--step2：创建hash分区表 expect：fillfactor为无效值合理报错
drop table if exists t_partition_hash_0067_02;
-- 创建分区表
create table t_partition_hash_0067_02
(
    id           integer,     -- 替换为 integer 类型
    use_filename varchar(20), -- 替换为 varchar
    filename     varchar(255),
    text         varchar(2000)
) with (fillfactor = 101) -- PostgreSQL 的 fillfactor 设置
    partition by hash (id);
-- 使用 id 字段进行哈希分区

-- 创建分区 p1
create table p1 partition of t_partition_hash_0067_02 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table p2 partition of t_partition_hash_0067_02 for values with (modulus 2, remainder 1);
