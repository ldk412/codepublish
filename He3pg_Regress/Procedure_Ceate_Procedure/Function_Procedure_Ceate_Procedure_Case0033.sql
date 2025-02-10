-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 删除不存在的存储过程
DROP PROCEDURE nonexistent();
-- 预期结果：失败，提示 procedure nonexistent() does not exist