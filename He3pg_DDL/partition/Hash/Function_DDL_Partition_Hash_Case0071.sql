-- @testpoint: Hash分区表结合关键字 row movement
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0071_01;
-- 创建主表（分区表）
create table t_partition_hash_0071_01
(
    id   int,
    name varchar(100),
    age  int
) partition by hash (id);
-- 按 id 字段哈希分区

-- 创建分区 p1
create table p11 partition of t_partition_hash_0071_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table p12 partition of t_partition_hash_0071_01 for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功插入两条数据
insert into t_partition_hash_0071_01
values (1, '李四');
insert into t_partition_hash_0071_01
values (2, '王五');

--step3：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0071_02;
-- 创建主表（分区表）
create table t_partition_hash_0071_02
(
    id   int,
    name varchar(100),
    age  int
) partition by hash (id);
-- 按 id 字段哈希分区

-- 创建分区 p1
create table p21 partition of t_partition_hash_0071_02 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table p22 partition of t_partition_hash_0071_02 for values with (modulus 2, remainder 1);


--step4：插入数据 expect：成功插入两条数据
insert into t_partition_hash_0071_02
values (1, '李四');
insert into t_partition_hash_0071_02
values (2, '王五');

--step5：查询数据 expect：表中成功展示step2中插入的两条数据
select *
from t_partition_hash_0071_01;

--step6：查询数据 expect：表中成功展示step4中插入的两条数据
select *
from t_partition_hash_0071_02;

--step7：清理环境 expect：成功
drop table if exists t_partition_hash_0071_01;
drop table if exists t_partition_hash_0071_02;
