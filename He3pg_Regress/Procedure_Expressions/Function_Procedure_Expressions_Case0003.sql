-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 localtime 和 now() 的时间部分是否匹配
-- 预期结果：成功
SELECT now()::time::text = localtime::text;
-- ?column? 
-- ----------
-- t
-- (1 row)