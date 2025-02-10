-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 current_time 和 localtime 的值是否与 now() 的时间部分匹配
-- 预期结果：成功
SELECT now()::timetz::text = current_time::text;
-- ?column? 
-- ----------
-- t
-- (1 row)