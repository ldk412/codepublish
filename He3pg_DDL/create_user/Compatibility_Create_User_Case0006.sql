-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建monadmin用户

--step1:create user if not exists创建monadmin用户;expect成功
drop user if exists u_create_user_0006;
create user if not exists u_create_user_0006 monadmin password 'Test@123';
select usename,usemonitoradmin from pg_user where usename='u_create_user_0006';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0006 cascade;
drop schema if exists u_create_user_0006 cascade;