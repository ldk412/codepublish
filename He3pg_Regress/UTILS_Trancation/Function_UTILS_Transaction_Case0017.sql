-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 17：在只读事务中更新数据
-- 预期：失败（只读事务中不允许更新数据）
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
SET TRANSACTION READ ONLY;
UPDATE comm_test SET id = 30 WHERE id = 1;