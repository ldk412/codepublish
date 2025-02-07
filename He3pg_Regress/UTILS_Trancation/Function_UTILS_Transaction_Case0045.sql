-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 45：在只读事务中创建规则
-- 预期：失败（只读事务中不允许创建规则）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE RULE rule_comm_test AS ON INSERT TO comm_test DO NOTHING;