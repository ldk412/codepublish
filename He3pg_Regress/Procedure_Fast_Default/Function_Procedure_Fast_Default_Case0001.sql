-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 设置搜索路径并创建模式，预期成功
SET search_path = fast_default;
CREATE SCHEMA fast_default;