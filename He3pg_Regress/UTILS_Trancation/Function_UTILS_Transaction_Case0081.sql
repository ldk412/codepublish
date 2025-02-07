-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 81：在事务中删除角色并提交
-- 预备：创建角色
CREATE ROLE role_comm_test;
-- 预期：成功（角色删除后提交，角色不存在）
BEGIN;
DROP ROLE role_comm_test;
COMMIT;
-- 预期：失败（角色不存在）
SELECT * FROM pg_roles WHERE rolname = 'role_comm_test';