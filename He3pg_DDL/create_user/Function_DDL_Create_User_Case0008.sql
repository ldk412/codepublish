-- @owner：chenyingrui
-- @testpoint: create user 创建用户设置失效日期

--step1:create user 创建用户设置失效日期;expect成功
drop user if exists u_create_user_0009;
create user u_create_user_0009 with password 'Test@123' valid until '2026-02-18';
select usename,valuntil from pg_user where usename='u_create_user_0009';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0009;
drop schema if exists u_create_user_0009 cascade;
