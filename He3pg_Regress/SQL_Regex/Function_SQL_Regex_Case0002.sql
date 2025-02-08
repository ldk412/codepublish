-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例2：测试简单量化的回溯引用，成功
SELECT 'bbbbb' ~ '^([bc])\1*$' AS t;
-- 预期结果：t

