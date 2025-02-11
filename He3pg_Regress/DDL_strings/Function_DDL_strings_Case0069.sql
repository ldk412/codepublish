-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin

-- 测试正则表达式 SUBSTRING（NULL 输入时返回 NULL），成功
SELECT SUBSTRING('abcdefg' FROM '(b|c)' FOR NULL) IS NULL AS "True";
-- 预期结果：
-- true

