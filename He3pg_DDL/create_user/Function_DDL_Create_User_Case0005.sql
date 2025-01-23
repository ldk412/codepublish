-- @owner：chenyingrui
-- @testpoint: create user 创建超级用户

--step1:create user 创建超级用户;expect成功
drop user if exists u_create_user_0006;
create user u_create_user_0006 with password 'Test@123' superuser;
select usename,usesuper from pg_user where usename='u_create_user_0006';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0006;
drop schema if exists u_create_user_0006 cascade;