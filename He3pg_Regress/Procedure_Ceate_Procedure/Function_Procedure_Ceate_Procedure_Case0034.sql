-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 删除存储过程
DROP PROCEDURE ptest1;
DROP PROCEDURE ptest2;
-- 预期结果：成功

-- 删除表
DROP TABLE cp_test;
-- 预期结果：成功

-- 删除用户
DROP USER regress_cp_user1;
-- 预期结果：成功