-- @owner：chenyingrui
-- @testpoint: create user 创建普通用户

--step1:create user 创建普通用户;expect成功
drop user if exists u_create_user_0005;
create user u_create_user_0005 with password 'Test@123' nosuperuser;
select usename,usesuper from pg_user where usename='u_create_user_0005';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0005;
drop schema if exists u_create_user_0005 cascade;