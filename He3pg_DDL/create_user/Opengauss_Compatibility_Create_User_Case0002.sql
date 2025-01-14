-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建已存在用户

--step1:create user if not exists创建已存在用户;expect:创建成功，报notice
drop user if exists u_create_user_0002;
create user u_create_user_0002 password 'Test@123';
select usename from pg_user where usename='u_create_user_0002';
create user if not exists u_create_user_0002 password 'Test@123';
select usename from pg_user where usename='u_create_user_0002';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0002 cascade;
drop schema if exists u_create_user_0002 cascade;