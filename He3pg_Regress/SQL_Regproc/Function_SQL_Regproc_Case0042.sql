-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例42：测试不存在的对象，失败
SELECT regprocedure('ng_catalog.abs(numeric)');
-- 预期结果：ERROR: schema "ng_catalog" does not exist

