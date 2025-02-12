-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符的优先级
SELECT 3<=/**/2, 2>=/**/3, 2<>/**/2;
-- 预期结果：成功，输出
--  ?column? | ?column? | ?column?
-- ----------+----------+----------
--  f        | f        | f
-- (1 row)