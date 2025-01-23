
-- @owner yuchen

-- @testpoint: 将过程语言的访问权限赋予给指定的用户或角色

drop user if exists user_013;
create user user_013;

--expect:成功
grant usage on language sql to user_013;

--expect:成功
revoke all privileges on language sql from user_013;

drop user if exists user_013;