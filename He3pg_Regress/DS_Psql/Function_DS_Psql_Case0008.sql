-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 检查布尔变量设置（禁用）
\unset ON_ERROR_ROLLBACK
\echo :ON_ERROR_ROLLBACK
-- 预期结果：输出 off