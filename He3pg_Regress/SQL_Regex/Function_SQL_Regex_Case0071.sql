-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例71：测试可能导致状态过多的表达式，成功
SELECT 'x' ~ 'abcd(\m)+xyz';
-- 预期结果：f

