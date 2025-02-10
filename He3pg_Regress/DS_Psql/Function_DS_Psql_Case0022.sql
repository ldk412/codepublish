-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 命令（无结果返回）
select 10 as test01, 20 as test02 from generate_series(1,0) \gset
-- 预期结果：失败，提示 no rows returned for \gset