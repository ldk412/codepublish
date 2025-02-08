-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例33：测试不存在的对象，失败
DROP ROLE regress_regrole_test;
SELECT regoper('||//');
-- 预期结果：ERROR: operator does not exist: ||//

