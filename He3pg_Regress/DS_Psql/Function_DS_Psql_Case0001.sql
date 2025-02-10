-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 设置变量失败：无效变量名
\set invalid/name foo
-- 预期结果：失败，提示 invalid variable name: "invalid/name"