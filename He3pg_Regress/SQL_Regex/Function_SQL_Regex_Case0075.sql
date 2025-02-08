-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例75：测试可能导致状态过多的表达式，成功
SELECT 'x' ~ 'x|(?:\M)+';
-- 预期结果：t

