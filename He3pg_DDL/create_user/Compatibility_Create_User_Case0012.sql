-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建密码失效账户，首次登陆合理报错，修改密码后正常

--step1:create user if not exists创建密码失效账户;expect首次登陆合理报错，修改密码后正常
drop user if exists u_create_user_0012;
create user if not exists u_create_user_0012 identified by 'Test@123' expired;
set role u_create_user_0012 password 'Test@123';
select usename from pg_user where usename='u_create_user_0012';
alter role u_create_user_0012 identified by 'Test@1234' replace 'Test@123';

--step2:清理环境;expect:成功
reset role;
drop user if exists u_create_user_0012 cascade;
drop schema if exists u_create_user_0012 cascade;