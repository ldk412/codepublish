-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 78：在事务中创建角色并提交
-- 预期：成功（角色创建后提交，角色存在）
BEGIN;
CREATE ROLE role_comm_test;
COMMIT;
-- 预期：成功（角色存在）
SELECT * FROM pg_roles WHERE rolname = 'role_comm_test';