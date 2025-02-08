-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试错误的 DISTINCT 使用，预期失败
select aggfns(distinct a,b,c order by i)
  from (values (1,1,'foo')) v(a,b,c), generate_series(1,2) i;--fail

-- 测试错误的 DISTINCT 使用，预期失败
select aggfns(distinct a,b,c order by a,b+1)
  from (values (1,1,'foo')) v(a,b,c), generate_series(1,2) i;--fail

-- 测试错误的 DISTINCT 使用，预期失败
select aggfns(distinct a,b,c order by a,b,i,c)
  from (values (1,1,'foo')) v(a,b,c), generate_series(1,2) i;--fail

-- 测试错误的 DISTINCT 使用，预期失败
select aggfns(distinct a,a,c order by a,b)
  from (values (1,1,'foo')) v(a,b,c), generate_series(1,2) i;--fail