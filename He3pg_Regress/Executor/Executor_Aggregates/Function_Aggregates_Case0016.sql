-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(a order by b)
  from (values (1,4),(2,3),(3,1),(4,2)) v(a,b);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(a order by a)
  from (values (1,4),(2,3),(3,1),(4,2)) v(a,b);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(a order by a desc)
  from (values (1,4),(2,3),(3,1),(4,2)) v(a,b);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(b order by a desc)
  from (values (1,4),(2,3),(3,1),(4,2)) v(a,b);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(distinct a)
  from (values (1),(2),(1),(3),(null),(2)) v(a);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(distinct a order by a)
  from (values (1),(2),(1),(3),(null),(2)) v(a);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(distinct a order by a desc)
  from (values (1),(2),(1),(3),(null),(2)) v(a);

-- 测试 DISTINCT 和 ORDER BY 组合，成功
select array_agg(distinct a order by a desc nulls last)
  from (values (1),(2),(1),(3),(null),(2)) v(a);