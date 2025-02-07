-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 20：在只读事务中创建索引
-- 预期：失败（只读事务中不允许创建索引）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE INDEX idx_comm_test_id ON comm_test (id);