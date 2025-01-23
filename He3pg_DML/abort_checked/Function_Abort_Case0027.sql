-- @testpoint: 修改视图后回滚
-- @owner: fanfada

--step1：创建数据;expect：成功
drop table if exists t_abort_027 cascade;
drop view if exists v_abort_027 cascade;
drop schema if exists schema_abort_027;
create table t_abort_027(id int,name varchar(20));
insert into t_abort_027 values(1,'hello'),(2,'world');
create view v_abort_027 as select * from t_abort_027;
create schema schema_abort_027;
select schemaname,viewname from pg_views where viewname = 'v_abort_027';
select * from v_abort_027;
--step2：开始事务;expect：成功
start transaction;
--step3：修改视图所属模式;expect：成功
alter view v_abort_027 set schema schema_abort_027;
--step4：通过系统表查询视图信息;expect：成功
select schemaname,viewname,definition from pg_views where viewname = 'v_abort_027';
--step5：回滚;expect：成功
rollback;
select schemaname,viewname from pg_views where viewname = 'v_abort_027';
--step6：开始事务;expect：成功
start transaction;
--step7：修改视图名称;expect：成功
alter view v_abort_027 rename to v_abort_027_new;
select * from v_abort_027_new;
--step8：回滚;expect：成功
rollback;
select * from v_abort_027;
--step9：开始事务;expect：成功
start transaction;
select schemaname,viewname,definition from pg_views where viewname = 'v_abort_027';
--step10：设置视图选项;expect：成功
alter view if exists v_abort_027 set (security_barrier = true);
alter view if exists v_abort_027 set (security_barrier = false);
--step11：重置视图选项;expect：成功
alter view if exists v_abort_027 reset (security_barrier);
--step12：给视图id列设置默认值;expect：成功
alter view if exists v_abort_027 alter column id set default 5;
--step13：取消默认值;expect：成功
alter view if exists v_abort_027 alter column id drop default;
--step14：回滚;expect：成功
rollback;
select schemaname,viewname,definition from pg_views where viewname = 'v_abort_027';
select * from v_abort_027;
--step15：清理环境;expect：成功
drop schema if exists schema_abort_027 cascade;
drop view if exists v_abort_027 cascade;
drop table if exists t_abort_027 cascade;
