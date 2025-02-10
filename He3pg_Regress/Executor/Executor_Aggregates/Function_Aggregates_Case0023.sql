-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
DROP AGGREGATE  IF EXISTS my_rank(VARIADIC "any" ORDER BY VARIADIC "any");
DROP AGGREGATE  IF EXISTS my_percentile_disc(float8 ORDER BY anyelement);

DROP AGGREGATE  IF EXISTS test_rank(VARIADIC "any" ORDER BY VARIADIC "any");
DROP AGGREGATE  IF EXISTS test_percentile_disc(float8 ORDER BY anyelement);
DROP AGGREGATE  IF EXISTS least_agg(variadic items anyarray);
create aggregate my_rank(VARIADIC "any" ORDER BY VARIADIC "any") (
    stype = internal,
    sfunc = ordered_set_transition_multi,
    finalfunc = rank_final,
    finalfunc_extra = true,
  hypothetical
);

alter aggregate my_rank(VARIADIC "any" ORDER BY VARIADIC "any")
    rename to test_rank;
create aggregate my_percentile_disc(float8 ORDER BY anyelement) (
    stype = internal,
    sfunc = ordered_set_transition,
    finalfunc = percentile_disc_final,
    finalfunc_extra = true,
  finalfunc_modify = read_write
);

alter aggregate my_percentile_disc(float8 ORDER BY anyelement)
    rename to test_percentile_disc;
DROP FUNCTION  IF EXISTS least_accum(anyelement, variadic anyarray);
drop aggregate if exists least_agg(variadic items anyarray);
create function least_accum(anyelement, variadic anyarray)
    returns anyelement language sql as
'select least($1, min($2[i])) from generate_subscripts($2,1) g(i)';
create aggregate least_agg(variadic items anyarray) (
    stype = anyelement, sfunc = least_accum
    );


-- 测试有序集合聚合函数，成功
select p, percentile_cont(p) within group (order by x::float8)
from generate_series(1,5) x,
     (values (0::float8),(0.1),(0.25),(0.4),(0.5),(0.6),(0.75),(0.9),(1)) v(p)
group by p order by p;

-- 测试有序集合聚合函数，预期失败（语法错误）
-- select p, percentile_cont(p order by p) within group (order by x)
-- from generate_series(1,5) x,
--      (values (0::float8),(0.1),(0.25),(0.4),(0.5),(0.6),(0.75),(0.9),(1)) v(p)
-- group by p order by p;--fail

-- -- 测试有序集合聚合函数，预期失败（语法错误）
-- select p, sum() within group (order by x::float8)
-- from generate_series(1,5) x,
--      (values (0::float8),(0.1),(0.25),(0.4),(0.5),(0.6),(0.75),(0.9),(1)) v(p)
-- group by p order by p;--fail
--
-- -- 测试有序集合聚合函数，预期失败（语法错误）
-- select p, percentile_cont(p,p)
-- from generate_series(1,5) x,
--      (values (0::float8),(0.1),(0.25),(0.4),(0.5),(0.6),(0.75),(0.9),(1)) v(p)
-- group by p order by p;-- fail

-- 测试有序集合聚合函数，成功
select percentile_cont(0.5) within group (order by b) from aggtest;

-- 测试有序集合聚合函数，成功
select percentile_cont(0.5) within group (order by b), sum(b) from aggtest;

-- 测试有序集合聚合函数，成功
select percentile_cont(0.5) within group (order by thousand) from tenk1;

-- 测试有序集合聚合函数，成功
select percentile_disc(0.5) within group (order by thousand) from tenk1;

-- 测试有序集合聚合函数，成功
select rank(3) within group (order by x)
from (values (1),(1),(2),(2),(3),(3),(4)) v(x);

-- 测试有序集合聚合函数，成功
select cume_dist(3) within group (order by x)
from (values (1),(1),(2),(2),(3),(3),(4)) v(x);

-- 测试有序集合聚合函数，成功
select percent_rank(3) within group (order by x)
from (values (1),(1),(2),(2),(3),(3),(4),(5)) v(x);

-- 测试有序集合聚合函数，成功
select dense_rank(3) within group (order by x)
from (values (1),(1),(2),(2),(3),(3),(4)) v(x);

-- 测试有序集合聚合函数，成功
select percentile_disc(array[0,0.1,0.25,0.5,0.75,0.9,1]) within group (order by thousand)
from tenk1;

-- 测试有序集合聚合函数，成功
select percentile_cont(array[0,0.25,0.5,0.75,1]) within group (order by thousand)
from tenk1;

-- 测试有序集合聚合函数，成功
select percentile_disc(array[[null,1,0.5],[0.75,0.25,null]]) within group (order by thousand)
from tenk1;

-- 测试有序集合聚合函数，成功
select percentile_cont(array[0,1,0.25,0.75,0.5,1,0.3,0.32,0.35,0.38,0.4]) within group (order by x)
from generate_series(1,6) x;

-- 测试有序集合聚合函数，成功
select ten, mode() within group (order by string4) from tenk1 group by ten;

-- 测试有序集合聚合函数，成功
select percentile_disc(array[0.25,0.5,0.75]) within group (order by x)
from unnest('{fred,jim,fred,jack,jill,fred,jill,jim,jim,sheila,jim,sheila}'::text[]) u(x);

-- 测试有序集合聚合函数，成功
select pg_collation_for(percentile_disc(1) within group (order by x collate "POSIX"))
  from (values ('fred'),('jim')) v(x);

-- 测试有序集合聚合函数，成功
select test_rank(3) within group (order by x)
from (values (1),(1),(2),(2),(3),(3),(4)) v(x);

-- 测试有序集合聚合函数，成功
select test_percentile_disc(0.5) within group (order by thousand) from tenk1;

-- 测试有序集合聚合函数，预期失败（语法错误）
-- select rank(x) within group (order by x) from generate_series(1,5) x;--fail

-- 测试有序集合聚合函数，预期失败（语法错误）
-- select array(select percentile_disc(a) within group (order by x)
--                from (values (0.3),(0.7)) v(a) group by a)
--   from generate_series(1,5) g(x);--fail

-- 测试有序集合聚合函数，预期失败（语法错误）
-- select rank(sum(x)) within group (order by x) from generate_series(1,5) x;--fail

-- 测试有序集合聚合函数，预期失败（类型不匹配）
-- select rank(3) within group (order by x) from (values ('fred'),('jim')) v(x);--fail

-- 测试有序集合聚合函数，预期失败（语法错误）
-- select rank(3) within group (order by stringu1,stringu2) from tenk1;--fail

-- 测试有序集合聚合函数，预期失败（类型不匹配）
-- select rank('fred') within group (order by x) from generate_series(1,5) x;--fail

-- 测试有序集合聚合函数，成功
select rank('adam'::varchar) within group (order by x) from (values ('fred'),('jim')) v(x);

-- 测试有序集合聚合函数，成功
select rank('3') within group (order by x) from generate_series(1,5) x;



-- 测试有序集合聚合函数，预期失败（语法错误）
select rank(0) within group (order by x) from generate_series(1,0) x;--fail

-- 创建视图 aggordview1，成功
create view aggordview1 as
select ten,
       percentile_disc(0.5) within group (order by thousand) as p50,
       percentile_disc(0.5) within group (order by thousand) filter (where hundred=1) as px,
       rank(5,'AZZZZ',50) within group (order by hundred, string4 desc, hundred)
  from tenk1
 group by ten order by ten;

-- 查询视图 aggordview1，成功
select pg_get_viewdef('aggordview1');
select * from aggordview1 order by ten;

-- 删除视图 aggordview1，成功
drop view aggordview1;

-- 测试有序集合聚合函数，成功
select least_agg(q1,q2) from int8_tbl;

-- 测试有序集合聚合函数，成功
select least_agg(variadic array[q1,q2]) from int8_tbl;