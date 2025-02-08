-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例7：测试量化的回溯引用在更大表达式中，成功
SELECT 'abc abc abc' ~ '^(\w+)( \1)+$' AS t;
-- 预期结果：t

