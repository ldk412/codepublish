-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例41：测试不存在的对象，失败
SELECT regproc('ng_catalog.now');
-- 预期结果：ERROR: schema "ng_catalog" does not exist

