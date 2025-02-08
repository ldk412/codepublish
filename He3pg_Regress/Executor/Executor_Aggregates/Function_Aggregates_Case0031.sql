-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试分组表达式的排序敏感匹配，成功
select v||'a', case v||'a' when 'aa' then 1 else 0 end, count(*)
  from unnest(array['a','b']) u(v)
 group by v||'a' order by 1;

-- 测试分组表达式的排序敏感匹配，成功
select v||'a', case when v||'a' = 'aa' then 1 else 0 end, count(*)
  from unnest(array['a','b']) u(v)
 group by v||'a' order by 1;