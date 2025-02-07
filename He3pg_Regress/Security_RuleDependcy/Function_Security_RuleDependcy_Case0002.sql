-- @testpoint: Regress, Function, Security_RuleDependcy
-- @owner: wuxiaofeng 
-- 创建用户和表，用于后续测试
create user test_user;
create table test_table(id int);
alter table test_table owner to test_user;

-- 删除拥有对象的用户，预期失败
-- ERROR:  role "test_user" cannot be dropped because some objects depend on it
drop user test_user;
