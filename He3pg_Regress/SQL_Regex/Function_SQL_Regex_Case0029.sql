-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例29：测试后顾断言，成功
SELECT regexp_matches('abb', '(?<=a)b*');
-- 预期结果：{bb}

