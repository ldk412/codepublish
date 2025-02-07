-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 34：在事务中创建存储过程并回滚
-- 预期：成功（存储过程创建后回滚，存储过程不存在）
BEGIN;
CREATE OR REPLACE PROCEDURE proc_comm_test()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO comm_test (id) VALUES (100);
END;
$$;
ROLLBACK;
-- 预期：失败（存储过程不存在）
CALL proc_comm_test();