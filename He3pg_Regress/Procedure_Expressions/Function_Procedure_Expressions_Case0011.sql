-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试重置 search_path 后 current_schema 的值
-- 预期结果：成功
RESET search_path;
SELECT current_schema;
-- current_schema 
-- ----------------
-- public
-- (1 row)