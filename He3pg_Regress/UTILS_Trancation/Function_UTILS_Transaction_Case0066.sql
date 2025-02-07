-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 66：在事务中删除数据库并提交
-- 预备：创建数据库
CREATE DATABASE db_comm_test;
-- 预期：成功（数据库删除后提交，数据库不存在）
BEGIN;
DROP DATABASE db_comm_test;
COMMIT;
-- 预期：失败（数据库不存在）
SELECT * FROM pg_database WHERE datname = 'db_comm_test';