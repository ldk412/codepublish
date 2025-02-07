-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 84：在事务中创建函数并回滚
-- 预期：成功（函数创建后回滚，函数不存在）
BEGIN;
CREATE OR REPLACE FUNCTION func_comm_test() RETURNS INT AS $$
BEGIN
    RETURN 1;
END;
$$ LANGUAGE plpgsql;
ROLLBACK;
-- 预期：失败（函数不存在）
SELECT func_comm_test();