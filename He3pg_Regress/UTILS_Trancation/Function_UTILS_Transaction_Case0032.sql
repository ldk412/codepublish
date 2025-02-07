-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 32：在事务中删除视图并回滚
-- 预期：成功（视图删除后回滚，视图仍然存在）

BEGIN;
DROP VIEW v_comm_test;
ROLLBACK;
-- 预期：成功（视图仍然存在）
SELECT * FROM v_comm_test;