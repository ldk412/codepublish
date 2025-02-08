-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例13：测试可能导致数组越界的表达式，成功
SELECT substring('asd TO foo' FROM ' TO (([a-z0-9._]+|"([^"]+|"")+")+)');
-- 预期结果：foo

