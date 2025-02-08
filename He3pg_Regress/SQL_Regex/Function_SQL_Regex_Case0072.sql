-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例72：测试可能导致状态过多的表达式，成功
SELECT 'a' ~ '^abcd*(((((^(a c(e?d)a+|)+|)+|)+|)+|a)+|)';
-- 预期结果：f

