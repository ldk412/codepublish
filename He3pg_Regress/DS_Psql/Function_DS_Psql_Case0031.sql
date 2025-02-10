-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gexec 命令（FETCH_COUNT 模式）
\set FETCH_COUNT 1
select 'select 1 as ones', 'select x.y, x.y*2 as double from generate_series(1,4) as x(y)'
union all
select 'drop table gexec_test', NULL
union all
select 'drop table gexec_test', 'select ''2000-01-01''::date as party_over'
\gexec
-- 预期结果：成功，执行查询并输出结果

-- 取消 FETCH_COUNT 模式，预期成功
\unset FETCH_COUNT