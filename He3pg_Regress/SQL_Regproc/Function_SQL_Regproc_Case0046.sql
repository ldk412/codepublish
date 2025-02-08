-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例46：测试不存在的角色，失败
SELECT regrole('Nonexistent');
-- 预期结果：ERROR: role "nonexistent" does not exist

