-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创用户同时指定createdb

--step1:create user if not exists创用户同时指定createdb;expect成功
drop user if exists u_create_user_0013;
create user if not exists u_create_user_0013 createdb password 'Test@123';
select usename,usecreatedb from pg_user where usename='u_create_user_0013';
select nspname  from pg_catalog.pg_namespace where nspname='u_create_user_0013';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0013 cascade;
drop schema if exists u_create_user_0013 cascade;
