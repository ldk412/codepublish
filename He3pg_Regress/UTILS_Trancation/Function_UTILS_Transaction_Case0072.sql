-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 72：在事务中删除模式并回滚
-- 预备：创建模式
CREATE SCHEMA schema_comm_test;
-- 预期：成功（模式删除后回滚，模式仍然存在）
BEGIN;
DROP SCHEMA schema_comm_test;
ROLLBACK;
-- 预期：成功（模式仍然存在）
SELECT * FROM pg_namespace WHERE nspname = 'schema_comm_test';