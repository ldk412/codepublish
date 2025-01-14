-- @testpoint: create user if not exists创建poladmin用户

--step1:create user if not exists创建poladmin用户;expect成功
drop user if exists u_create_user_0005;
create user u_create_user_0005 poladmin password 'Test@123';
select usename,usepolicyadmin from pg_user where usename='u_create_user_0005';

SELECT usename, usesuper, usecreatedb FROM pg_user WHERE usename='u_create_user_0005';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0005 cascade;
drop schema if exists u_create_user_0005 cascade;