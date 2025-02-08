-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例31：测试后顾断言，成功
SELECT regexp_matches('abc', 'a(?<=a)b*(?<=b)c*');
-- 预期结果：{abc}

