-- @testpoint: Regress, Function, Security_RuleDependcy
-- @owner: wuxiaofeng 
-- 创建用户和表，赋予用户权限
create user test_user2;
create table test_table2(id int);
grant all on test_table2 to test_user2;

-- 部分撤销用户权限，预期删除用户失败
-- ERROR:  role "test_user2" cannot be dropped because some objects depend on it
revoke select, insert on test_table2 from test_user2;
drop user test_user2;
