-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例44：测试不存在的对象，失败
SELECT regtype('ng_catalog.int4');
-- 预期结果：ERROR: schema "ng_catalog" does not exist

