-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例27：测试前瞻断言，成功
SELECT regexp_matches('b', '(?=b)b');
-- 预期结果：{b}

