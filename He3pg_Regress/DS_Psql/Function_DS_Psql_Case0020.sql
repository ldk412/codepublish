-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 在 FETCH_COUNT 模式下
select 3 as x, 4 as y \gset pref01_ \echo :pref01_x \echo :pref01_y
-- 预期结果：成功，输出变量值
-- 3
-- 4