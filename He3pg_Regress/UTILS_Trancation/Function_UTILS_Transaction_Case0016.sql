-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 16：在事务中更新数据并回滚
-- 预期：成功（数据更新后回滚，更新未生效）
BEGIN;
UPDATE comm_test SET id = 20 WHERE id = 1;
ROLLBACK;
-- 预期：失败（数据未更新）
SELECT * FROM comm_test WHERE id = 20;