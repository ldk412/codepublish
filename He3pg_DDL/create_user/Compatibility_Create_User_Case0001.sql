-- @testpoint: create user if not exists创建不存在用户

--step1:create user if not exists创建不存在用户;expect:成功
drop user if exists u_create_user_0001;
create user u_create_user_0001 with password 'Test@123';
select * from pg_user where usename='u_create_user_0001';

--step2:清理环境;expect:成功
DROP USER IF EXISTS u_create_user_0001;

drop schema if exists u_create_user_0001 cascade;