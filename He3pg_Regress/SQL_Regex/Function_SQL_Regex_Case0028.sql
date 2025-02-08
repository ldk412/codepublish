-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例28：测试前瞻断言，成功
SELECT regexp_matches('a', '(?=b)b');
-- 预期结果：(0 rows)

