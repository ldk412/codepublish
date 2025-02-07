-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 86：在事务中删除函数并提交
-- 预备：创建函数
CREATE OR REPLACE FUNCTION func_comm_test() RETURNS INT AS $$
BEGIN
    RETURN 1;
END;
$$ LANGUAGE plpgsql;
-- 预期：成功（函数删除后提交，函数不存在）
BEGIN;
DROP FUNCTION func_comm_test();
COMMIT;
-- 预期：失败（函数不存在）
SELECT func_comm_test();