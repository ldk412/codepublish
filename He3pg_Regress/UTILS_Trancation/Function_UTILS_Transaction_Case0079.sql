-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 79：在事务中创建角色并回滚
-- 预期：成功（角色创建后回滚，角色不存在）
BEGIN;
CREATE ROLE role_comm_test;
ROLLBACK;
-- 预期：失败（角色不存在）
SELECT * FROM pg_roles WHERE rolname = 'role_comm_test';