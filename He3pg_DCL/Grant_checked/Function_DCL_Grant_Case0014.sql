
-- @owner yuchen

-- @testpoint: 将模式的访问权限赋予指定的用户或角色

drop user if exists user_014;
create user user_014;
drop schema if exists test;
create schema test;
--expect:成功
grant create on schema test to user_014;
--expect:成功
revoke all privileges on schema test from user_014;

drop schema if exists test;
drop user if exists user_014;