-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 18：在事务中创建索引并提交
-- 预期：成功（索引创建后提交，索引存在）
BEGIN;
CREATE INDEX idx_comm_test_id ON comm_test (id);
COMMIT;
-- 预期：成功（索引存在）
SELECT * FROM pg_indexes WHERE tablename = 'comm_test';