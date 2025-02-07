-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 24：在事务中创建触发器并回滚
-- 预期：成功（触发器创建后回滚，触发器不存在）
BEGIN;
CREATE TRIGGER trg_comm_test
BEFORE INSERT ON comm_test
FOR EACH ROW EXECUTE FUNCTION pg_sleep(1);
ROLLBACK;
-- 预期：失败（触发器不存在）
SELECT * FROM pg_triggers WHERE tgname = 'trg_comm_test';