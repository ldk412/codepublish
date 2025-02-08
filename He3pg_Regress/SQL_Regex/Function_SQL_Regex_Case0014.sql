-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例14：测试简单的正则表达式匹配，成功
SELECT substring('a' FROM '((a))+');
-- 预期结果：a

