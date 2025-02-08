-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例94：测试使用无效字符代码，失败
-- 使用无效的十六进制字符代码
SELECT 'a' ~ '\x7fffffff';
-- 预期结果：ERROR: invalid regular expression: invalid escape \ sequence