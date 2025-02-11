-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：测试链式聚合的逻辑，验证GROUPING SETS在复杂聚合中的行为。

-- 链式聚合测试

explain (costs off)
  select a, b, sum(c), sum(sum(c)) over (order by a,b) as rsum
    from gstest2 group by cube (a,b) order by rsum, a, b;
select a, b, sum(v.x)
  from (values (1),(2)) v(x), gstest_data(v.x)
 group by cube (a,b) order by a,b;

-- 预期结果：查询能够正常执行，且结果符合预期。