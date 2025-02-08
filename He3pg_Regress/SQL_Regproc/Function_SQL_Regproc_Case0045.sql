-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例45：测试不存在的角色，失败
SELECT regrole('regress_regrole_test');
-- 预期结果：ERROR: role "regress_regrole_test" does not exist

