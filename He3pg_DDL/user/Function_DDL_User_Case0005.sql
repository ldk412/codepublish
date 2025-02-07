-- @owner: zhangshuai3
-- @testpoint: 修改用户名

--创建用户
drop user if exists test_user007;
create user test_user007 login password 'Tt@123456';
--修改用户名
ALTER USER test_user007 RENAME TO jimy;
--删除用户
drop user jimy;
