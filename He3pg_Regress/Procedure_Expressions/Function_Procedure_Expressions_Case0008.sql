-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 current_schema 的默认值是否为 public
-- 预期结果：成功
SELECT current_schema;
-- current_schema 
-- ----------------
-- public
-- (1 row)