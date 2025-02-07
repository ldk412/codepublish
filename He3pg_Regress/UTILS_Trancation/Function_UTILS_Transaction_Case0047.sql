-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 47：在事务中删除规则并回滚
-- 预期：成功（规则删除后回滚，规则仍然存在）
BEGIN;
DROP RULE rule_comm_test ON comm_test;
ROLLBACK;
-- 预期：成功（规则仍然存在）
SELECT * FROM pg_rules WHERE rulename = 'rule_comm_test';