-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 44：在事务中创建规则并回滚
-- 预期：成功（规则创建后回滚，规则不存在）
BEGIN;
CREATE RULE rule_comm_test AS ON INSERT TO comm_test DO NOTHING;
ROLLBACK;
-- 预期：失败（规则不存在）
SELECT * FROM pg_rules WHERE rulename = 'rule_comm_test';