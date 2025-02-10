-- @testpoint: Regress, Function, Procedure_Expressions
-- @owner: huangwei
-- 测试 current_catalog 和 current_database() 是否匹配
-- 预期结果：成功
SELECT current_catalog = current_database();
-- ?column? 
-- ----------
-- t
-- (1 row)