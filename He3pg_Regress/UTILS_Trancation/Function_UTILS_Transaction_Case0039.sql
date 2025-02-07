-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 39：在事务中创建序列并回滚
-- 预期：成功（序列创建后回滚，序列不存在）
BEGIN;
CREATE SEQUENCE seq_comm_test START 1;
ROLLBACK;
-- 预期：失败（序列不存在）
SELECT nextval('seq_comm_test');