-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 localtimestamp 和 now() 的时间戳部分是否匹配
-- 预期结果：成功
SELECT now()::timestamp::text = localtimestamp::text;
-- ?column? 
-- ----------
-- t
-- (1 row)