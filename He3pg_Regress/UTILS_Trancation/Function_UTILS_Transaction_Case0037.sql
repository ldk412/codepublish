-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 37：在事务中删除存储过程并回滚
-- 预期：成功（存储过程删除后回滚，存储过程仍然存在）
BEGIN;
DROP PROCEDURE proc_comm_test;
ROLLBACK;
-- 预期：成功（存储过程仍然存在）
CALL proc_comm_test();