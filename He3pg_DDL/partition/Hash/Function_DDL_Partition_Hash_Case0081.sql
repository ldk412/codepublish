-- @testpoint: Hash分区表中查看分区信息
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0081_01;
-- 创建主分区表 t_partition_hash_0081_01
create table t_partition_hash_0081_01
(
    id   INT,
    name VARCHAR(100),
    age  INT
) partition by hash (id);

-- 创建第一个分区 p1
create table t_partition_hash_0081_01_p1 partition of t_partition_hash_0081_01 for values with (modulus 2, remainder 0);

-- 创建第二个分区 p2
create table t_partition_hash_0081_01_p2 partition of t_partition_hash_0081_01 for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功插入四条数据
insert into t_partition_hash_0081_01
values (1, '张三', 25);
insert into t_partition_hash_0081_01
values (2, '张三', 26);
insert into t_partition_hash_0081_01
values (3, '张三', 27);
insert into t_partition_hash_0081_01
values (4, '张三', 28);

--step3：查看分区信息 expect：成功
SELECT t2.relname AS partition_name,
       t1.inhrelid::regclass AS parent_table,
       t1.inhparent AS parent_table_oid,
       t2.relkind AS partition_type
FROM pg_inherits t1
         JOIN pg_class t2 ON t1.inhrelid = t2.oid
WHERE t1.inhparent = (SELECT oid FROM pg_class WHERE relname = 't_partition_hash_0081_01')
ORDER BY t2.relname;


--step4：清理环境 expect：成功
drop table if exists t_partition_hash_0081_01;
