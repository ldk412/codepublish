-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 65：在只读事务中创建数据库
-- 预期：失败（只读事务中不允许创建数据库）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE DATABASE db_comm_test;