-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建带有createrole权限用户

--step1:create user if not exists创建带有createrole权限用户;expect成功
drop user if exists u_create_user_0007;
drop user if exists u_create_user_0007_1;
create user if not exists u_create_user_0007 createrole password 'Test@123';
set role u_create_user_0007 password 'Test@123';
create user if not exists u_create_user_0007_1 password 'Test@123';
reset role;
select usename from pg_user where usename='u_create_user_0007';
select usename from pg_user where usename='u_create_user_0007_1';

--step2:清理环境;expect:成功
reset role;
drop user if exists u_create_user_0007 cascade;
drop user if exists u_create_user_0007_1 cascade;
drop schema if exists u_create_user_0007 cascade;
drop schema if exists u_create_user_0007_1 cascade;