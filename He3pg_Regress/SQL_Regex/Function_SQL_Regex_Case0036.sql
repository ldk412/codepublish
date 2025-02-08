-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例36：测试后顾断言，成功
SELECT regexp_matches('a', 'a(?<!a)b*');
-- 预期结果：(0 rows)

