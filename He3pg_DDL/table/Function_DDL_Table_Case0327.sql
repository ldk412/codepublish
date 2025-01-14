-- @owner: cr13
-- @date: 2023-02-18
-- @testpoint: 在list分区表上创建local索引后,使用order by查询

--step1:创建分区表 expect:成功
drop table if exists t_partition_truncate_0327_01,t_partition_truncate_0327_02 cascade;
create table t_partition_truncate_0327_01 (a int,b int);
create table t_partition_truncate_0327_02(a int, b int)
partition by list(a)
(
partition p1 values (1,2),
partition p2 values (3,4));

--step2:向表1插入数据 expect:成功
insert into t_partition_truncate_0327_01 select generate_series(1,4);

--step3:创建索引 expect:成功
drop index if exists i_partition_truncate_0327_01;
create index i_partition_truncate_0327_01 on t_partition_truncate_0327_02(b) local;
drop index if exists i_partition_truncate_0327_02;
create index i_partition_truncate_0327_02 on t_partition_truncate_0327_01(b);

--step4:修改表分区 expect:成功
alter table t_partition_truncate_0327_02 exchange partition (p1)  with table t_partition_truncate_0327_01 verbose;

--step5:使用order by查询表数据 expect:成功
select * from t_partition_truncate_0327_01 order by a;
select * from t_partition_truncate_0327_02 order by a;

--step6:清理环境 expect:成功
drop table if exists t_partition_truncate_0327_01,t_partition_truncate_0327_02 cascade;