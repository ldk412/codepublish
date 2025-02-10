-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 在 FETCH_COUNT 模式下（多行结果）
select 10 as test01, 20 as test02 from generate_series(1,3) \gset
-- 预期结果：失败，提示 more than one row returned for \gset