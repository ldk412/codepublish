-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 6：在只读事务中创建表
-- 预期：失败（只读事务中不允许创建表）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE TABLE read_only_test (id INT);