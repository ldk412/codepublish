-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地创建存储过程
CREATE PROCEDURE ptestx(OUT a int) LANGUAGE SQL AS $$ INSERT INTO cp_test VALUES (1, 'a') $$;
-- 预期结果：失败，RROR:  return type mismatch in function declared to return record