-- @testpoint: Regress, Function, Security_RuleDependcy
-- @owner: wuxiaofeng 
-- 创建用户和表，赋予用户权限
create user test_user3;
create table test_table3(id int);
grant all on test_table3 to test_user3;

-- 完全撤销用户权限，预期删除用户成功
revoke all on test_table3 from test_user3;
drop user test_user3;