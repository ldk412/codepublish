-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 64：在事务中创建数据库并回滚
-- 预期：成功（数据库创建后回滚，数据库不存在）
BEGIN;
CREATE DATABASE db_comm_test;
ROLLBACK;
-- 预期：失败（数据库不存在）
SELECT * FROM pg_database WHERE datname = 'db_comm_test';