-- @testpoint: Hash分区表结合（foreign key）match full
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0082_01;
-- 创建主分区表 t_partition_hash_0082_01
create table if not exists t_partition_hash_0082_01
(
    id   SERIAL primary key,
    name VARCHAR(20)
) partition by hash (id);

-- 创建分区 p1
create table if not exists t_partition_hash_0082_01_p1 partition of t_partition_hash_0082_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table if not exists t_partition_hash_0082_01_p2 partition of t_partition_hash_0082_01 for values with (modulus 2, remainder 1);


 --step2：结合（foreign key）match full参数创建hash分区表 expect：成功
drop table if exists t_partition_hash_0082_02;
create table if not exists t_partition_hash_0082_02
(
    id   INT primary key,
    name VARCHAR(20),
    foreign key (id) references t_partition_hash_0082_01 (id) -- 外键约束
) partition by hash (id);

-- 创建 t_partition_hash_0082_02 的分区 p1 和 p2
create table if not exists t_partition_hash_0082_02_p1 partition of t_partition_hash_0082_02 for values with (modulus 2, remainder 0);

create table if not exists t_partition_hash_0082_02_p2 partition of t_partition_hash_0082_02 for values with (modulus 2, remainder 1);

--step3：插入数据 expect：t_partition_hash_0082_01表中成功插入两条数据
insert into t_partition_hash_0082_01 values(1,'张三');
insert into t_partition_hash_0082_01 values(2,'李四');

--step4：插入数据 expect：t_partition_hash_0082_02表中成功插入两条数据
insert into t_partition_hash_0082_02 values(1,'张三');
insert into t_partition_hash_0082_02 values(2,'李四');

--step5：查看数据 expect：t_partition_hash_0082_01表中包含两条数据
select * from t_partition_hash_0082_01;

--step6：查看数据 expect：t_partition_hash_0082_02表中包含两条数据
select * from t_partition_hash_0082_02;

--step7：清理环境 expect：成功
drop table if exists t_partition_hash_0082_02;
drop table if exists t_partition_hash_0082_01;
