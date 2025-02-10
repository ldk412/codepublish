-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试变量和特殊变量（设置变量）
\set foo bar
\echo :foo :'foo' :"foo"
-- 预期结果：成功，输出 'bar 'bar' "bar"'