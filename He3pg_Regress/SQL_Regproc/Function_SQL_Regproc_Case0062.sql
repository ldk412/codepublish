-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例62：测试不存在的角色，返回 NULL，成功
SELECT to_regrole('regress_regrole_test');
-- 预期结果：NULL

