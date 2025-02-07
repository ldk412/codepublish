-- @owner: fanfada
-- @testpoint: 设置弱口令，无法创建相关账号

--创建用户，数据库用户密码使用弱口令，合理报错
drop user if exists test_fri1;
create user test_fri1 with password '123456789';

--删除用户
drop user if exists test_fri1;
