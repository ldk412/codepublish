-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地创建存储过程
CREATE PROCEDURE ptestx() LANGUAGE SQL WINDOW AS $$ INSERT INTO cp_test VALUES (1, 'a') $$;
-- 预期结果：失败，提示 invalid attribute in procedure definition