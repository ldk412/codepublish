-- @owner: fanfada
-- @testpoint: 数据库用户密码必须包括数字

--创建用户，数据库用户密码不包括数字，合理报错
drop user if exists test_fri1;
create user test_fri1 with password 'sdafsddas@#FFV';

--删除用户
drop user if exists test_fri1;
