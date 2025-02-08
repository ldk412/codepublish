-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例89：测试 cfindloop 中的无限循环，成功
SELECT 'a' ~ '.. ()|\1';
-- 预期结果：f

