-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例54：测试不存在的对象，返回 NULL，成功
SELECT to_regclass('pg_classes');
-- 预期结果：NULL

