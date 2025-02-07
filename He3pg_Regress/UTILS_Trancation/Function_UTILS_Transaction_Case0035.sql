-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 35：在只读事务中创建存储过程
-- 预期：失败（只读事务中不允许创建存储过程）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE OR REPLACE PROCEDURE proc_comm_test()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO comm_test (id) VALUES (100);
END;
$$;