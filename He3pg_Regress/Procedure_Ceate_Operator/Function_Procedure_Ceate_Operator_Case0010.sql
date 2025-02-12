-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符的边缘情况
SELECT 2 !=/**/ 1, 2 !=/**/ 2;
-- 预期结果：成功，输出
--  ?column? | ?column?
-- ----------+----------
--  t        | f
-- (1 row)