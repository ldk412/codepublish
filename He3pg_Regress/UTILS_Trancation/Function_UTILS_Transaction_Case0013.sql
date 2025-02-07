-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 13：在事务中删除数据并提交
-- 预期：成功（数据删除后提交，数据不存在）
BEGIN;
DELETE FROM comm_test WHERE id = 1;
COMMIT;
-- 预期：失败（数据不存在）
SELECT * FROM comm_test WHERE id = 1;