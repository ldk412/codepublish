-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例65：测试不存在的模式，返回 NULL，成功
SELECT to_regnamespace('Nonexistent');
-- 预期结果：NULL

