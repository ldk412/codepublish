-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例39：测试后顾断言，成功
SELECT regexp_matches('foobar', '(?<=foo)b+');
-- 预期结果：{b}

