-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例77：测试回溯引用与非贪婪量词的组合，成功
SELECT 'Programmer' ~ '(\w).*?\1' AS t;
-- 预期结果：t

