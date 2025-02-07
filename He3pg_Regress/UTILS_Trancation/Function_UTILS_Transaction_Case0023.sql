-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 23：在事务中创建触发器并提交
-- 预期：成功（触发器创建后提交，触发器存在）
BEGIN;
CREATE TRIGGER trg_comm_test
BEFORE INSERT ON comm_test
FOR EACH ROW EXECUTE FUNCTION pg_sleep(1);
COMMIT;
-- 预期：成功（触发器存在）
SELECT * FROM pg_triggers WHERE tgname = 'trg_comm_test';