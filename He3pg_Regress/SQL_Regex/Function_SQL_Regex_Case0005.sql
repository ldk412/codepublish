-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例5：测试简单量化的回溯引用，成功
SELECT 'bbc' ~ '^([bc])\1*$' AS f;
-- 预期结果：f

