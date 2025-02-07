-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 41：在事务中删除序列并提交
-- 预期：成功（序列删除后提交，序列不存在）
BEGIN;
DROP SEQUENCE seq_comm_test;
COMMIT;
-- 预期：失败（序列不存在）
SELECT nextval('seq_comm_test');