-- @owner chenyingrui
-- @testpoint: create user 创建密码失效账户，修改密码后正常

--step1:create user 创建密码失效账户;expect修改密码后正常
drop user if exists u_create_user_0012;
create user u_create_user_0012 with password 'Test@123' valid until '2000-02-18';
select usename,valuntil from pg_user where usename='u_create_user_0012';
alter role u_create_user_0012 with password 'Test@123' valid until '2060-02-18';
select usename,valuntil from pg_user where usename='u_create_user_0012';

--step2:清理环境;expect:成功
reset role;
drop user if exists u_create_user_0012;
drop schema if exists u_create_user_0012 cascade;