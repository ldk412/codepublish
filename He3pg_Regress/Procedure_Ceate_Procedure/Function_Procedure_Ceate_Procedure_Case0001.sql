-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 调用不存在的存储过程
CALL nonexistent();  -- error
-- 预期结果：失败，提示 procedure nonexistent() does not exist