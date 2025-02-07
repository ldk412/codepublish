-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 71：在事务中删除模式并提交
-- 预备：创建模式
CREATE SCHEMA schema_comm_test;
-- 预期：成功（模式删除后提交，模式不存在）
BEGIN;
DROP SCHEMA schema_comm_test;
COMMIT;
-- 预期：失败（模式不存在）
SELECT * FROM pg_namespace WHERE nspname = 'schema_comm_test';