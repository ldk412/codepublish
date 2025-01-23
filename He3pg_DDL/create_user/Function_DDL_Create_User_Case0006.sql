-- @owner：chenyingrui
-- @testpoint: create user 创建带有createrole权限用户

--step1:create user 创建带有createrole权限用户;expect成功
drop user if exists u_create_user_0007;
drop user if exists u_create_user_0007_1;
create user u_create_user_0007 with password 'Test@123' createrole;
\c - u_create_user_0007
create role u_create_user_0007_1 password 'Test@123';
reset role;
select rolname,rolcreaterole from pg_roles where rolname='u_create_user_0007';
select rolname,rolcreaterole from pg_roles where rolname='u_create_user_0007_1';

--step2:清理环境;expect:成功
reset role;
drop user if exists u_create_user_0007;
drop user if exists u_create_user_0007_1;
drop schema if exists u_create_user_0007 cascade;
drop schema if exists u_create_user_0007_1 cascade;