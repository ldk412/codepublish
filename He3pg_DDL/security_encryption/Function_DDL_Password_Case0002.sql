-- @owner: fanfada
-- @testpoint: 数据库用户密码加密验证

-- 设置密码加密规则
set password_encryption = 'sm3';

--创建用户，密码符合规则，成功
drop user if exists test_fri1;
create user test_fri1 with password 'aOoC2MC]mt';

-- 查询加密后的密码
select rolname, rolpassword, rolreplication from pg_authid where rolname = 'test_fri1';

--删除用户
drop user if exists test_fri1;
