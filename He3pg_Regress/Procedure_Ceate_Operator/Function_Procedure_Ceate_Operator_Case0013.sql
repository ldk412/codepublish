-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符的优先级
SELECT true<>-1 BETWEEN 1 AND 1;  -- BETWEEN has prec. above <> but below Op
-- 预期结果：成功，输出
--  ?column?
-- ----------
--  t
-- (1 row)