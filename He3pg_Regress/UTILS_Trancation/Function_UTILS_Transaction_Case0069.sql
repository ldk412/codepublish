-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 69：在事务中创建模式并回滚
-- 预期：成功（模式创建后回滚，模式不存在）
BEGIN;
CREATE SCHEMA schema_comm_test;
ROLLBACK;
-- 预期：失败（模式不存在）
SELECT * FROM pg_namespace WHERE nspname = 'schema_comm_test';