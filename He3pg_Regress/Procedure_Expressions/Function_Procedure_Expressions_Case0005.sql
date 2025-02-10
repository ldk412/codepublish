-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 current_timestamp 的精度是否大于等于 current_timestamp(0) 的精度
-- 预期结果：成功
SELECT length(current_timestamp::text) >= length(current_timestamp(0)::text);
-- ?column? 
-- ----------
-- t
-- (1 row)