-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 22：在事务中删除索引并回滚
-- 预期：成功（索引删除后回滚，索引仍然存在）
BEGIN;
DROP INDEX idx_comm_test_id;
ROLLBACK;
-- 预期：成功（索引仍然存在）
SELECT * FROM pg_indexes WHERE tablename = 'comm_test';