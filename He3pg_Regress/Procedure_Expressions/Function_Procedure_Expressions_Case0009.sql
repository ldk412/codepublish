-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试设置 search_path 为不存在的 schema 'notme' 后 current_schema 的值
-- 预期结果：失败（current_schema 应为空）
SET search_path = 'notme';
SELECT current_schema;
-- current_schema 
-- ----------------
-- 
-- (1 row)