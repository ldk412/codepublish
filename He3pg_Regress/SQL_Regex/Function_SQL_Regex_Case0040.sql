-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例40：测试后顾断言，成功
SELECT regexp_matches('foobar', '(?<=oo)b+');
-- 预期结果：{b}

