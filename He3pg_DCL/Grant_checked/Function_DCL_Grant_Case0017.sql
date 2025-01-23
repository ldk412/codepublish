
-- @owner yuchen

-- @testpoint: 将sysadmin权限赋予指定的角色

--创建表
drop table if exists comm_test;
create table comm_test(id int);

drop user if exists user_017;
create user user_017;

--expect:成功
grant all privileges ON comm_test to user_017;
--expect:成功
revoke all privileges on comm_test from user_017;
drop user if exists user_017;