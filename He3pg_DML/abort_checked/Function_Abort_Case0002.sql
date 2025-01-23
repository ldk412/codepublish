-- @testpoint: 修改模式后回滚事务
-- @owner: fanfada

--step1：开始事务；expect：成功
start transaction ;

--step2：查看数据；expect：成功
select s.nspname,u.usename as nspowner from pg_namespace s, pg_user u where nspname='ds' and s.nspowner = u.usesysid;

--step3：创建模式；expect：成功
create user u_abort_test PASSWORD 'Bigdata@123';
create schema ds AUTHORIZATION u_abort_test;
select s.nspname,u.usename as nspowner from pg_namespace s, pg_user u where s.nspname='ds' and s.nspowner = u.usesysid;

--step4：修改模式名称；expect：成功
alter schema ds RENAME to ds_new;
select s.nspname,u.usename as nspowner from pg_namespace s, pg_user u where nspname='ds_new' and s.nspowner = u.usesysid;

--step5：创建用户并修改模式拥有者；expect：成功
create user  u_abort PASSWORD 'Bigdata@123';
alter schema  ds_new OWNER to u_abort;
select s.nspname,u.usename as nspowner from pg_namespace s, pg_user u where nspname='ds_new' and s.nspowner = u.usesysid;

--step6：回滚事务；expect：成功
rollback;

--step7：查看表；expect：成功
select s.nspname,u.usename as nspowner from pg_namespace s, pg_user u where (nspname='ds_new' or nspname='ds') and s.nspowner = u.usesysid;

--step8：清理环境；expect：成功
drop schema  if exists ds_new;
drop user  if exists u_abort;
drop user  if exists u_abort_test;
