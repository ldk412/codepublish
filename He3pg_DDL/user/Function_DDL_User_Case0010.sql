-- @owner: fanfada
-- @testpoint: 数据库用户密码必须包括大小写字母

--创建用户，数据库用户密码必须不包括大小写字母，合理报错
drop user if exists test_fri1;
create user test_fri1 with password 'das1564a1d6_mt';

--删除用户
drop user if exists test_fri1;
