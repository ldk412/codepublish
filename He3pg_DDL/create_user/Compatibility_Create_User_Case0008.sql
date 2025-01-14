-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建用户设置生效日期

--step1:create user if not exists创建用户设置生效日期;expect成功
drop user if exists u_create_user_0008;
create user if not exists u_create_user_0008 valid begin '2022-02-18' password 'Test@123';
select usename,valbegin from pg_user where usename='u_create_user_0008';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0008 cascade;
drop schema if exists u_create_user_0008 cascade;