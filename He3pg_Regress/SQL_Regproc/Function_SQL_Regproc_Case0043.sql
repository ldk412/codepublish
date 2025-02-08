-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例43：测试不存在的对象，失败
SELECT regclass('ng_catalog.pg_class');
-- 预期结果：ERROR: schema "ng_catalog" does not exist

