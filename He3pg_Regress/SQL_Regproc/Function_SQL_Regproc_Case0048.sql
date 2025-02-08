-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例48：测试不存在的模式，失败
SELECT regnamespace('Nonexistent');
-- 预期结果：ERROR: schema "nonexistent" does not exist

