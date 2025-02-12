-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：测试链式聚合的逻辑，验证GROUPING SETS在复杂聚合中的行为。

-- 链式聚合测试
select a, b, grouping(a,b), sum(v), count(*), max(v)
  from gstest1 group by grouping sets ((a,b),(a+1,b+1),(a+2,b+2)) order by 3,6;
explain (costs off)
  select a, b, grouping(a,b), sum(v), count(*), max(v)
    from gstest1 group by grouping sets ((a,b),(a+1,b+1),(a+2,b+2)) order by 3,6;
select a, b, sum(c), sum(sum(c)) over (order by a,b) as rsum
  from gstest2 group by cube (a,b) order by rsum, a, b;

-- 预期结果：查询能够正常执行，且结果符合预期。