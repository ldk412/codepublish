-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例4：测试简单量化的回溯引用，成功
SELECT 'xxx' ~ '^([bc])\1*$' AS f;
-- 预期结果：f

