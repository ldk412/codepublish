-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例18：测试 regexp_match 函数，成功
SELECT regexp_match('abc', 'd') IS NULL;
-- 预期结果：t

