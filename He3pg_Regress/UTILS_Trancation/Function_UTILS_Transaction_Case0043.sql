-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 43：在事务中创建规则并提交
-- 预期：成功（规则创建后提交，规则存在）
BEGIN;
CREATE RULE rule_comm_test AS ON INSERT TO comm_test DO NOTHING;
COMMIT;
-- 预期：成功（规则存在）
SELECT * FROM pg_rules WHERE rulename = 'rule_comm_test';