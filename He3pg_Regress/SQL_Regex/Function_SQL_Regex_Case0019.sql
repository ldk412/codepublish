-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例19：测试 regexp_match 函数，成功
SELECT regexp_match('abc', '(B)(c)', 'i');
-- 预期结果：{b,c}

