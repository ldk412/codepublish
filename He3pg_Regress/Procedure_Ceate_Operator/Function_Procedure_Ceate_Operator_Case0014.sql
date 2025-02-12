-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符的优先级
SELECT false<>/**/1 BETWEEN 1 AND 1;
-- 预期结果：成功，输出
--  ?column?
-- ----------
--  t
-- (1 row)