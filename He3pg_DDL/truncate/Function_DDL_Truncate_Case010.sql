-- @testpoint: truncate 清空不存在的分区,合理报错
-- @owner: fanfada

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_010;
create table t_ddl_truncate_010(id int)
partition by list(id);

create table P_20241 partition of t_ddl_truncate_010 for values in (1);
create table P_20242 partition of t_ddl_truncate_010 for values in (2);
insert into t_ddl_truncate_010 values (1),(2);

--step2:alter table truncate 清空不存在的分区 expect:合理报错
truncate table P_20243;

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_010;
