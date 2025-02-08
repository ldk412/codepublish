-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例32：测试后顾断言，成功
SELECT regexp_matches('ab', 'a(?<=a)b*(?<=b)c*');
-- 预期结果：{ab}

