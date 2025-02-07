-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 12：在只读事务中插入数据
-- 预期：失败（只读事务中不允许插入数据）
BEGIN;
SET TRANSACTION READ ONLY;
INSERT INTO comm_test (id) VALUES (3);