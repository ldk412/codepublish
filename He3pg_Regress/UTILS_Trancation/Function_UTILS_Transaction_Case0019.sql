-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 19：在事务中创建索引并回滚
-- 预期：成功（索引创建后回滚，索引不存在）
BEGIN;
CREATE INDEX idx_comm_test_id ON comm_test (id);
ROLLBACK;
-- 预期：失败（索引不存在）
SELECT * FROM pg_indexes WHERE tablename = 'comm_test';