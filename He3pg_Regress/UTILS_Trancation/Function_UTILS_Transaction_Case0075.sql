-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 75：在只读事务中创建用户
-- 预期：失败（只读事务中不允许创建用户）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE USER user_comm_test PASSWORD 'password';