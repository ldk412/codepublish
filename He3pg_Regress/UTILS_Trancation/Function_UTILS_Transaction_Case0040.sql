-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 40：在只读事务中创建序列
-- 预期：失败（只读事务中不允许创建序列）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE SEQUENCE seq_comm_test START 1;