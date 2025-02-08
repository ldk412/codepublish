-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例63：测试不存在的角色，返回 NULL，成功
SELECT to_regrole('Nonexistent');
-- 预期结果：NULL

