
-- @owner yuchen

-- @testpoint: 回收角色上的sysadmin权限

--创建表
drop table if exists comm_test;
create table comm_test(id int);

drop user if exists user_018;
create user user_018;
--expect:成功
grant all privileges on comm_test to user_018;
--expect:成功
revoke all privileges on comm_test from user_018;
drop user if exists user_018;