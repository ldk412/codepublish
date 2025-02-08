-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例37：测试后顾断言，成功
SELECT regexp_matches('b', '(?<=b)b');
-- 预期结果：(0 rows)

