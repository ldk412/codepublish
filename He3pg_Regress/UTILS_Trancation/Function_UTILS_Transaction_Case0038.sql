-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 38：在事务中创建序列并提交
-- 预期：成功（序列创建后提交，序列存在）
BEGIN;
CREATE SEQUENCE seq_comm_test START 1;
COMMIT;
-- 预期：成功（序列存在）
SELECT nextval('seq_comm_test');