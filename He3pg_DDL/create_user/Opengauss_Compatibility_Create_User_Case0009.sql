-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建用户设置失效日期

--step1:create user if not exists创建用户设置失效日期;expect成功
drop user if exists u_create_user_0009;
create user if not exists u_create_user_0009 valid until '2022-02-18' password 'Test@123';
select usename,valuntil from pg_user where usename='u_create_user_0009';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0009 cascade;
drop schema if exists u_create_user_0009 cascade;