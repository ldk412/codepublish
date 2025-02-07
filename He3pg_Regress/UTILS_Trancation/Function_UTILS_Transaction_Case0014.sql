-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 14：在事务中删除数据并回滚
-- 预期：成功（数据删除后回滚，数据仍然存在）
BEGIN;
DELETE FROM comm_test WHERE id = 1;
ROLLBACK;
-- 预期：成功（数据仍然存在）
SELECT * FROM comm_test WHERE id = 1;