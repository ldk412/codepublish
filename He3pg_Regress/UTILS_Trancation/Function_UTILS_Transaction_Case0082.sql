-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 82：在事务中删除角色并回滚
-- 预备：创建角色
CREATE ROLE role_comm_test;
-- 预期：成功（角色删除后回滚，角色仍然存在）
BEGIN;
DROP ROLE role_comm_test;
ROLLBACK;
-- 预期：成功（角色仍然存在）
SELECT * FROM pg_roles WHERE rolname = 'role_comm_test';