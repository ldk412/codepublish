-- @owner chenyingrui
-- @testpoint: create user 创建用户使用password设置密码

--step1:create user 创建用户使用password设置密码;expect成功
drop user if exists u_create_user_0010;
create user u_create_user_0010 with password 'Test@123';
select usename from pg_user where usename='u_create_user_0010';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0010;
drop schema if exists u_create_user_0010 cascade;