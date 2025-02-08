-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例87：测试贪婪性可以被外层量词覆盖，成功
SELECT regexp_matches('llmmmfff', '^(l*?){1,1}?(.*){1,1}?(f*)$');
-- 预期结果：{"",llmmm,fff}

