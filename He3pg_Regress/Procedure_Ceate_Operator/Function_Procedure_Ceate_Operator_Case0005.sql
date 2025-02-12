-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试操作符
SELECT point '(1,2)' <% widget '(0,0,3)' AS t,
       point '(1,2)' <% widget '(0,0,1)' AS f;
-- 预期结果：成功，输出 t | f
--           ---+---
--           t | f
--           (1 row)