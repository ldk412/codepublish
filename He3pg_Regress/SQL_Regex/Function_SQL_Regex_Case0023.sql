-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例23：测试前瞻断言，成功
SELECT regexp_matches('abc', 'a(?=b)b*(?=c)c*');
-- 预期结果：{abc}

