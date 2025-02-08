-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例47：测试不存在的角色，失败
SELECT regrole('foo.bar');
-- 预期结果：ERROR: invalid name syntax

