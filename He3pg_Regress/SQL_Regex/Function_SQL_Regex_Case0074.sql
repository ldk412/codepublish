-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例74：测试可能导致状态过多的表达式，成功
SELECT 'x' ~ 'xyz(\Y\Y)+';
-- 预期结果：f

