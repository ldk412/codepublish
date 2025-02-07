-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 67：在事务中删除数据库并回滚
-- 预备：创建数据库
CREATE DATABASE db_comm_test;
-- 预期：成功（数据库删除后回滚，数据库仍然存在）
BEGIN;
DROP DATABASE db_comm_test;
ROLLBACK;
-- 预期：成功（数据库仍然存在）
SELECT * FROM pg_database WHERE datname = 'db_comm_test';