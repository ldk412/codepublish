-- @testpoint: truncate清空分区表,表名不加schema
-- @owner: fanfada

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_009;
create table t_ddl_truncate_009(id int)
partition by list(id);

create table P_20241 partition of t_ddl_truncate_009 for values in (1);
create table P_20242 partition of t_ddl_truncate_009 for values in (2);

insert into t_ddl_truncate_009 values (1),(2);

--step2:alter table truncate清空分区表,表名不加schema expect:成功,查询p1分区数据不存在
truncate table P_20241;
select * from t_ddl_truncate_009;

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_009;
