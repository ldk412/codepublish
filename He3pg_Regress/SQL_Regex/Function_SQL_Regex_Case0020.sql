-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例20：测试 regexp_match 函数，失败
SELECT regexp_match('abc', 'Bd', 'ig');
-- 预期结果：ERROR: regexp_match does not support the global option
-- HINT: Use the regexp_matches function instead.

