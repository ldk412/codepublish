-- @owner：chenyingrui
-- @testpoint: create user 创建用户并禁用其登陆权限

--step1:create user 创建用户并禁用其登陆权限;expect成功
drop user if exists u_create_user_0008;
create user u_create_user_0008 with password 'Test@123' nologin;
select rolname,rolcanlogin from pg_roles where rolname='u_create_user_0008';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0008;
drop schema if exists u_create_user_0008 cascade;