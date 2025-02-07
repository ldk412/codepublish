-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 77：在事务中删除用户并回滚
-- 预备：创建用户
CREATE USER user_comm_test PASSWORD 'password';
-- 预期：成功（用户删除后回滚，用户仍然存在）
BEGIN;
DROP USER user_comm_test;
ROLLBACK;
-- 预期：成功（用户仍然存在）
SELECT * FROM pg_user WHERE usename = 'user_comm_test';