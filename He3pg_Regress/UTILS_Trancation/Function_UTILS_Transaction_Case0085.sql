-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 85：在只读事务中创建函数
-- 预期：失败（只读事务中不允许创建函数）
BEGIN;
SET TRANSACTION READ ONLY;
CREATE OR REPLACE FUNCTION func_comm_test() RETURNS INT AS $$
BEGIN
    RETURN 1;
END;
$$ LANGUAGE plpgsql;