-- @testpoint: Hash分区表中插入数据，验证按照分区键进行分区
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0072_01;
-- 创建主表（分区表）
create table t_partition_hash_0072_01
(
    id   int,
    name varchar(100),
    age  int
) partition by hash (id);
-- 按 id 字段哈希分区

-- 创建分区 p1
create table p1 partition of t_partition_hash_0072_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table p2 partition of t_partition_hash_0072_01 for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功插入256条数据
insert into t_partition_hash_0072_01 values( generate_series(1, 256),  '张三', random()*100);

--step3：查看分区表数据 expect：数据总数为256条
select count(*) from t_partition_hash_0072_01;

--step4：清理环境 expect：成功
drop table if exists t_partition_hash_0072_01;
