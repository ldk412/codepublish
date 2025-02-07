-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 46：在事务中删除规则并提交
-- 预期：成功（规则删除后提交，规则不存在）
BEGIN;
DROP RULE rule_comm_test ON comm_test;
COMMIT;
-- 预期：失败（规则不存在）
SELECT * FROM pg_rules WHERE rulename = 'rule_comm_test';