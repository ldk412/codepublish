-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例42：测试单字符或括号表达式的前瞻断言优化，成功
SELECT 'xy' ~ 'x(?=[xy])';
-- 预期结果：t

