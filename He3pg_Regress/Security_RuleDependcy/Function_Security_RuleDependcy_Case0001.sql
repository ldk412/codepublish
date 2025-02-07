-- @testpoint: Regress, Function, Security_RuleDependcy
-- @owner: wuxiaofeng 
-- 创建表，预期成功
drop table if exists comm_test;
create table comm_test(id int);

-- 给表添加注释信息，预期成功
comment on table comm_test is '测试表注释添加成功';