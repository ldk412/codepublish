-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 检查布尔变量设置（无效值）
\set ON_ERROR_ROLLBACK foo
-- 预期结果：失败，提示 unrecognized value "foo" for "ON_ERROR_ROLLBACK"