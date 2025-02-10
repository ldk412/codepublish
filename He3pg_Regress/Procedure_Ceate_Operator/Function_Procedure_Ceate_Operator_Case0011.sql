-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符的注释处理
SELECT 2 !=-- comment to be removed by psql
  1;
-- 预期结果：成功，输出
--  ?column?
-- ----------
--  t
-- (1 row)