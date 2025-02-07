-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 25：在只读事务中创建触发器
-- 预期：失败（只读事务中不允许创建触发器）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE TRIGGER trg_comm_test
BEFORE INSERT ON comm_test
FOR EACH ROW EXECUTE FUNCTION pg_sleep(1);