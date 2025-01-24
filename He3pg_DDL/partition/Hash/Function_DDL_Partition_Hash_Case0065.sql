-- @testpoint: Hash分区表结合 with 子句（ORIENTATION=ROW）
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0065_01;
-- 创建主表，指定哈希分区方式
create table t_partition_hash_0065_01
(
    id           INTEGER
        constraint t_partition_hash_0065_01_id_nn not null,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);

-- 创建分区 p1
create table t_partition_hash_0065_01_p1 partition of t_partition_hash_0065_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table t_partition_hash_0065_01_p2 partition of t_partition_hash_0065_01 for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功插入一条数据
insert into t_partition_hash_0065_01
values (1, '李', '李四', '数学老师');

--step3：清理环境 expect：成功
drop table if exists t_partition_hash_0065_01;
