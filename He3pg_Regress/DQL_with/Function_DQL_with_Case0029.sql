-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 31：ordering by the path column has same effect as SEARCH DEPTH FIRST（预期成功）

-- ordering by the path column has same effect as SEARCH DEPTH FIRST，预期成功
drop table if exists graph;
create temp table graph( f int, t int, label text );
with recursive search_graph(f, t, label, path, cycle) as (
    select *, array[row(g.f, g.t)], false from graph g
    union all
    select g.*, path || row(g.f, g.t), row(g.f, g.t) = any(path)
    from graph g, search_graph sg
    where g.f = sg.t and not cycle
)
select * from search_graph order by path;