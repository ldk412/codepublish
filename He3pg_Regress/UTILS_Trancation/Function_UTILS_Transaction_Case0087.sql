-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 87：在事务中删除函数并回滚
-- 预备：创建函数
CREATE OR REPLACE FUNCTION func_comm_test() RETURNS INT AS $$
BEGIN
    RETURN 1;
END;
$$ LANGUAGE plpgsql;
-- 预期：成功（函数删除后回滚，函数仍然存在）
BEGIN;
DROP FUNCTION func_comm_test();
ROLLBACK;
-- 预期：成功（函数仍然存在）
SELECT func_comm_test();