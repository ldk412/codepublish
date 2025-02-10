-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试设置 search_path 为 pg_catalog 后 current_schema 的值
-- 预期结果：成功
SET search_path = 'pg_catalog';
SELECT current_schema;
-- current_schema 
-- ----------------
-- pg_catalog
-- (1 row)