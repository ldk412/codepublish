-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 current_timestamp 和 NOW() 是否匹配
-- 预期结果：成功
SELECT current_timestamp = NOW();
-- ?column? 
-- ----------
-- t
-- (1 row)