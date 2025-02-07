-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 15：在事务中更新数据并提交
-- 预期：成功（数据更新后提交，更新生效）
BEGIN;
UPDATE comm_test SET id = 10 WHERE id = 1;
COMMIT;
-- 预期：成功（数据更新生效）
SELECT * FROM comm_test WHERE id = 10;