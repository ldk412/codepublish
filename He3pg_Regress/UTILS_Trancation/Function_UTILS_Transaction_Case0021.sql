-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 21：在事务中删除索引并提交
-- 预期：成功（索引删除后提交，索引不存在）

BEGIN;
DROP INDEX idx_comm_test_id;
COMMIT;
-- 预期：失败（索引不存在）
SELECT * FROM pg_indexes WHERE tablename = 'comm_test';