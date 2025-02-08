-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例40：测试不存在的对象，失败
SELECT regoperator('ng_catalog.+(int4,int4)');
-- 预期结果：ERROR: operator does not exist: ng_catalog.+(int4,int4)

