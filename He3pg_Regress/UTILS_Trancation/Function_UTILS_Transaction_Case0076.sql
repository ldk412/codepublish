-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 76：在事务中删除用户并提交
-- 预备：创建用户
CREATE USER user_comm_test PASSWORD 'password';
-- 预期：成功（用户删除后提交，用户不存在）
BEGIN;
DROP USER user_comm_test;
COMMIT;
-- 预期：失败（用户不存在）
SELECT * FROM pg_user WHERE usename = 'user_comm_test';