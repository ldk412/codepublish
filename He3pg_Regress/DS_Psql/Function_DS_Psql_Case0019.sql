-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 在 FETCH_COUNT 模式下
\set FETCH_COUNT 1
select 1 as x, 2 as y \gset pref01_ \\ \echo :pref01_x
-- 预期结果：成功，输出变量值
-- 1