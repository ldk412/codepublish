-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 调用存储过程，带有拼接参数
CALL ptest1('xy' || 'zzy');  -- ok, constant-folded arg
-- 预期结果：成功