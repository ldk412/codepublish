-- @testpoint: truncate table加schema约束
-- @owner: fanfada

--step1:创建schema expect:成功
drop schema if exists s_ddl_truncate_003 cascade;
create schema s_ddl_truncate_003;

--step2:schema下建表并插入数据 expect:成功
drop table if exists s_ddl_truncate_003.t_ddl_truncate_003;
create table s_ddl_truncate_003.t_ddl_truncate_003(id int);
insert into s_ddl_truncate_003.t_ddl_truncate_003 values(1),(10);

--step3:truncate table加schema约束 expect:成功,查询为空
truncate s_ddl_truncate_003.t_ddl_truncate_003;
select * from s_ddl_truncate_003.t_ddl_truncate_003;

--step4:清理环境 expect:成功
drop schema if exists s_ddl_truncate_003 cascade;
