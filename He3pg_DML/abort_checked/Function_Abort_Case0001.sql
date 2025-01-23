-- @testpoint: 创建模式后回滚事务
-- @owner: fanfada

--step1：创建一个用户；expect：成功
drop user if exists  u_abort_01;
create user u_abort_01 with password 'password';
select * from pg_user;

--step2：开始事务；expect：成功
start transaction;
select * from pg_namespace;
--step3：查看数据；expect：成功
select nspname from pg_namespace where nspname = 'u_abort_01';

--step4：创建模式并指定所有者；expect：成功
create schema authorization  u_abort_01 create table films (title text, release date, awards text[]) create view winners as select title, release from films where awards is not  null;
select nspname from pg_namespace where nspname = 'u_abort_01';

--step5：回滚事务；expect：成功
rollback;

--step6：查看数据；expect：成功
select nspname from pg_namespace where nspname = 'u_abort_01';

--step7：清理环境；expect：成功
drop schema if exists u_abort_01 cascade;
drop user if exists u_abort_01;
