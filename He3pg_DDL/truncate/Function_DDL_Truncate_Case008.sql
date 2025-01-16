
-- @testpoint: alter table truncate清空分区表,表名加schema

--step1:创建schema expect:成功
drop schema if exists s_ddl_truncate_008 cascade;
create schema s_ddl_truncate_008;

--step2:创建表并插入数据 expect:成功
drop table if exists s_ddl_truncate_008.t_ddl_truncate_008;
create table s_ddl_truncate_008.t_ddl_truncate_008(id int)
partition by list(id)
(
    partition p1 values (1),
    partition p2 values (2)
);
insert into s_ddl_truncate_008.t_ddl_truncate_008 values (1),(2);

--step3:alter table truncate清空分区表,表名加schema expect:成功,查询p2分区数据为空
alter table s_ddl_truncate_008.t_ddl_truncate_008 truncate partition p2;
select * from s_ddl_truncate_008.t_ddl_truncate_008;

--step4:清理环境 expect:成功
drop schema if exists s_ddl_truncate_008 cascade;