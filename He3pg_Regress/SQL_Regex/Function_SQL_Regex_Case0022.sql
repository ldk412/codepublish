-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例22：测试前瞻断言，成功
SELECT regexp_matches('a', 'a(?=b)b*');
-- 预期结果：(0 rows)

