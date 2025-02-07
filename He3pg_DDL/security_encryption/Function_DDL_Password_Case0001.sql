-- @owner: fanfada
-- @testpoint: 创建用户密码长度校验，长度大于8位

--创建用户，密码长度大于8位，成功
drop user if exists test_fri1;
create user test_fri1 with password 'aOoC2MC]mt';

--创建用户，长度等于8位，合理报错
drop user if exists test_fri2;
create user test_fri2 with password 'aOoC2MC]';

--创建用户，长度小于8位，合理报错
drop user if exists test_fri3;
create user test_fri3 with password 'ds2S#';

--查询用户信息
select rolname, rolreplication from pg_authid where rolname = 'test_fri1';
select rolname, rolreplication from pg_authid where rolname = 'test_fri2';
select rolname, rolreplication from pg_authid where rolname = 'test_fri3';

--删除用户
drop user if exists test_fri1;
drop user if exists test_fri2;
drop user if exists test_fri3;
