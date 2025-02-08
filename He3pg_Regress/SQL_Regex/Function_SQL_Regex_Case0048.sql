-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例48：测试单字符或括号表达式的后顾断言优化，成功
SELECT 'xyy' ~ '(?<![xy])yy+';
-- 预期结果：f

