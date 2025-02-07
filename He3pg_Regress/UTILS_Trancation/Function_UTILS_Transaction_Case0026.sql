-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 26：在事务中删除触发器并提交
-- 预期：成功（触发器删除后提交，触发器不存在）
BEGIN;
DROP TRIGGER trg_comm_test ON comm_test;
COMMIT;
-- 预期：失败（触发器不存在）
SELECT * FROM pg_triggers WHERE tgname = 'trg_comm_test';