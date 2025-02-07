-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 36：在事务中删除存储过程并提交
-- 预期：成功（存储过程删除后提交，存储过程不存在）
BEGIN;
DROP PROCEDURE proc_comm_test;
COMMIT;
-- 预期：失败（存储过程不存在）
CALL proc_comm_test();