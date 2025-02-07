-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 63：在事务中创建数据库并提交
-- 预期：成功（数据库创建后提交，数据库存在）
BEGIN;
CREATE DATABASE db_comm_test;
COMMIT;
-- 预期：成功（数据库存在）
SELECT * FROM pg_database WHERE datname = 'db_comm_test';