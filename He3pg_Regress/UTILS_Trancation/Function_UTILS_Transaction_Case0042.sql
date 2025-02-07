-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 42：在事务中删除序列并回滚
-- 预期：成功（序列删除后回滚，序列仍然存在）
BEGIN;
DROP SEQUENCE seq_comm_test;
ROLLBACK;
-- 预期：成功（序列仍然存在）
SELECT nextval('seq_comm_test');