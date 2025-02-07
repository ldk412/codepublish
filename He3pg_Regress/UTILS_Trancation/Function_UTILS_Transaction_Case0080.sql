-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 80：在只读事务中创建角色
-- 预期：失败（只读事务中不允许创建角色）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE ROLE role_comm_test;