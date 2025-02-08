-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例38：测试后顾断言，成功
SELECT regexp_matches('foobar', '(?<=f)b+');
-- 预期结果：(0 rows)

