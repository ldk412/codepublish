-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例65：测试 pullback() 中的无限循环（CVE-2007-4772），成功
SELECT 'aa x' ~ '(^(?!aa)(?!bb)(?!cc))+';
-- 预期结果：f

