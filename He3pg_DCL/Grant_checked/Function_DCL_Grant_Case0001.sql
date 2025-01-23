
-- @owner yuchen

-- @testpoint:  将系统权限授权给用户或者角色。

drop user if exists user_001;
create user  user_001;

--创建表;expect:成功
drop table if exists comm_test;
create table comm_test(id int);

GRANT ALL  PRIVILEGES  ON comm_test to user_001;
REVOKE ALL PRIVILEGES ON TABLE comm_test from user_001;
drop user  user_001;
