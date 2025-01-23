
-- @owner yuchen

-- @testpoint: 将函数的访问权限赋予给指定的用户或角色

drop user if exists user_019;
create user user_019;

drop schema if exists test;
create schema test;
--expect:成功
grant execute on all functions in schema test to user_019;
--expect:成功
revoke all privileges on schema test from user_019;

drop schema test;
drop user user_019;