-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例76：测试生成 O(N) 状态但 O(N^2) 弧的表达式，失败
SELECT 'x' ~ repeat('x*y*z*', 1000);
-- 预期结果：ERROR: invalid regular expression: regular expression is too complex

