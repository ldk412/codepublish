-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例84：测试贪婪性可以被外层量词覆盖，成功
SELECT regexp_matches('llmmmfff', '^(l*?)(.*)(f*)$');
-- 预期结果：{"",llmmmfff,""}

