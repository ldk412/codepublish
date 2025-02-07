-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 70：在只读事务中创建模式
-- 预期：失败（只读事务中不允许创建模式）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE SCHEMA schema_comm_test;