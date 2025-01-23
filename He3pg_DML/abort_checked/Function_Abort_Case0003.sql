-- @testpoint: 删除模式后回滚事务
-- @owner: fanfada

--step1：创建模式；expect：成功
create schema ds_d;
select nspname from pg_namespace where nspname = 'ds_d';

--step2：开始事务；expect：成功
start transaction;

--stap3：删除模式；expect：成功
drop schema ds_d cascade;
select nspname from pg_namespace where nspname = 'ds_d';

--step4：回滚事务；expect：成功
rollback;

--step5：查询数据；expect：成功
select nspname from pg_namespace where nspname = 'ds_d';

--step6：清理环境；expect：成功
drop schema if exists  ds_d cascade;
