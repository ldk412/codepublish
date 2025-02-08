-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例12：测试量化的回溯引用在更大表达式中，成功
SELECT 'abc abc abd' ~ '^(.+)( \1)+$' AS f;
-- 预期结果：f

