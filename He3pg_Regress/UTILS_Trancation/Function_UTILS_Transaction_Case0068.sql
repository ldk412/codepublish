-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 68：在事务中创建模式并提交
-- 预期：成功（模式创建后提交，模式存在）
BEGIN;
CREATE SCHEMA schema_comm_test;
COMMIT;
-- 预期：成功（模式存在）
SELECT * FROM pg_namespace WHERE nspname = 'schema_comm_test';