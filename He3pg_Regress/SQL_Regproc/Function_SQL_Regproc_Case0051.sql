-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例51：测试不存在的对象，返回 NULL，成功
SELECT to_regoperator('++(int4,int4)');
-- 预期结果：NULL

