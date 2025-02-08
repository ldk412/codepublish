-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例24：测试前瞻断言，成功
SELECT regexp_matches('ab', 'a(?=b)b*(?=c)c*');
-- 预期结果：(0 rows)

