-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符的优先级
SELECT 2<=/**/3, 3>=/**/2, 2<>/**/3;
-- 预期结果：成功，输出
--  ?column? | ?column? | ?column?
-- ----------+----------+----------
--  t        | t        | t
-- (1 row)