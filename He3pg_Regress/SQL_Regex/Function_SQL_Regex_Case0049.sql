-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例49：测试单字符或括号表达式的后顾断言优化，成功
SELECT 'zyy' ~ '(?<![xy])yy+';
-- 预期结果：t

