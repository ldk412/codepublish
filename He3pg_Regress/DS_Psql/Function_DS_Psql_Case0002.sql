-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 设置变量失败：特殊变量值无效
\set AUTOCOMMIT foo
-- 预期结果：失败，提示 unrecognized value "foo" for "AUTOCOMMIT": Boolean expected