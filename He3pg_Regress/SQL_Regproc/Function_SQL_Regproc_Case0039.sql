-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例39：测试不存在的对象，失败
SELECT regoper('ng_catalog.||/');
-- 预期结果：ERROR: schema "ng_catalog" does not exist

