-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例43：测试单字符或括号表达式的前瞻断言优化，成功
SELECT 'xz' ~ 'x(?![xy])';
-- 预期结果：t

