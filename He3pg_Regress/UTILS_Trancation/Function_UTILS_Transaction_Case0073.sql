-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 73：在事务中创建用户并提交
-- 预期：成功（用户创建后提交，用户存在）
BEGIN;
CREATE USER user_comm_test PASSWORD 'password';
COMMIT;
-- 预期：成功（用户存在）
SELECT * FROM pg_user WHERE usename = 'user_comm_test';