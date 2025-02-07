-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 27：在事务中删除触发器并回滚
-- 预期：成功（触发器删除后回滚，触发器仍然存在）
BEGIN;
DROP TRIGGER trg_comm_test ON comm_test;
ROLLBACK;
-- 预期：成功（触发器仍然存在）
SELECT * FROM pg_triggers WHERE tgname = 'trg_comm_test';