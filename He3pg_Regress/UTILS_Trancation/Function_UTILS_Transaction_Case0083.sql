-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 83：在事务中创建函数并提交
-- 预期：成功（函数创建后提交，函数存在）
BEGIN;
CREATE OR REPLACE FUNCTION func_comm_test() RETURNS INT AS $$
BEGIN
    RETURN 1;
END;
$$ LANGUAGE plpgsql;
COMMIT;
-- 预期：成功（函数存在）
SELECT func_comm_test();