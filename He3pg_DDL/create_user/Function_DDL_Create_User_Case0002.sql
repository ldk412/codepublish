-- @owner chenyingrui
-- @testpoint: 创建已存在用户,合理报错

--step1:create user 创建已存在用户;expect:第一个create成功，第二个报错role "u_create_user_0002" already exists
drop user if exists u_create_user_0002;
create user u_create_user_0002 with password 'Test@123';
select usename from pg_user where usename='u_create_user_0002';
create user u_create_user_0002 with password 'Test@123';
select usename from pg_user where usename='u_create_user_0002';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0002;
drop schema if exists u_create_user_0002 cascade;
