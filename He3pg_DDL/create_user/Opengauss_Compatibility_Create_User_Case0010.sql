-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建用户使用password设置密码

--step1:create user if not exists创建用户使用password设置密码;expect成功
drop user if exists u_create_user_0010;
create user if not exists u_create_user_0010 password 'Test@123';
select usename from pg_user where usename='u_create_user_0010';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0010 cascade;
drop schema if exists u_create_user_0010 cascade;