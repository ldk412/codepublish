-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 以串行方式运行的并行追加操作
create function sp_test_func() returns setof text as
$$ select 'foo'::varchar union all select 'bar'::varchar $$
language sql stable;
select sp_test_func() order by 1;

-- 预期输出
--  sp_test_func 
-- --------------
--  bar
--  foo
