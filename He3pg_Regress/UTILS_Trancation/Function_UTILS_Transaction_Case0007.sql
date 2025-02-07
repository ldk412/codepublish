-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 7：在事务中删除表并回滚
-- 预期：成功（表删除后被回滚，仍然存在）
BEGIN;
DROP TABLE comm_test;
ROLLBACK;
-- 预期：成功（表仍然存在）
SELECT * FROM comm_test;