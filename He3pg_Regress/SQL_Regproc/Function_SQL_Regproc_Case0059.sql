-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例59：测试不存在的对象，返回 NULL，成功
SELECT to_regprocedure('ng_catalog.abs(numeric)');
-- 预期结果：NULL

