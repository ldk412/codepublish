-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建不存在用户

--step1:create user if not exists创建不存在用户;expect:成功
drop user if exists u_create_user_0001;
create user if not exists u_create_user_0001 password 'Test@123';
select usename from pg_user where usename='u_create_user_0001';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0001 cascade;
drop schema if exists u_create_user_0001 cascade;