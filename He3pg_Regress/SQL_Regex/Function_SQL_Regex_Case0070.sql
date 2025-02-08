-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例70：测试 fixempties() 中的无限循环（Tcl bugs 3604074, 3606683），成功
SELECT 'a' ~ '((((((a+|)+|)+|)+|)+|)+|)';
-- 预期结果：t

