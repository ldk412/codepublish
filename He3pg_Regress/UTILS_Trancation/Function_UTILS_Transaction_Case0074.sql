-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 74：在事务中创建用户并回滚
-- 预期：成功（用户创建后回滚，用户不存在）
BEGIN;
CREATE USER user_comm_test PASSWORD 'password';
ROLLBACK;
-- 预期：失败（用户不存在）
SELECT * FROM pg_user WHERE usename = 'user_comm_test';