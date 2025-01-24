-- @testpoint: Hash分区表结合LIKE INCLUDING  COMMENTS参数
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0061_01;
-- 创建 t_partition_hash_0061_01 表
create table t_partition_hash_0061_01
(
    id           INTEGER
        constraint t_partition_hash_0061_01_id_nn not null,
    use_filename VARCHAR(20),
    filename     VARCHAR(255),
    text         VARCHAR(2000)
) partition by hash (id);
-- 使用按 id 列的哈希分区

-- 创建第一个分区 p1
create table t_partition_hash_0061_01_p1 partition of t_partition_hash_0061_01 for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table t_partition_hash_0061_01_p2 partition of t_partition_hash_0061_01 for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功插入一条数据
insert into t_partition_hash_0061_01 values(1,'李','李四','数学老师');

--step3：使用like参数建表 expect：成功
create table t_partition_hash_0061_02 (like  t_partition_hash_0061_01 including comments);

--step4：插入数据 expect：成功插入数据
insert into t_partition_hash_0061_02 values(1,'李四','数学系','学生');

--step5：清理环境 expect：成功
drop table if exists t_partition_hash_0061_01;
drop table if exists t_partition_hash_0061_02;
