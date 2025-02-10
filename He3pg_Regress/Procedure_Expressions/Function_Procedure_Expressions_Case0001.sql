-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 current_date 的值是否与 now() 的日期部分匹配
-- 预期结果：成功
SELECT date(now())::text = current_date::text;
-- ?column? 
-- ----------
-- t
-- (1 row)