-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例66：测试不存在的模式，失败
SELECT to_regnamespace('foo.bar');
-- 预期结果：ERROR:  invalid name syntax