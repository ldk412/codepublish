-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：检查在分组时，功能依赖列是否被正确处理，不会被错误地置为NULL。

-- 检查功能依赖列是否被正确处理
select a, d, grouping(a,b,c)
  from gstest3
 group by grouping sets ((a,b), (a,c));
explain (costs off)
  select a, d, grouping(a,b,c)
    from gstest3
   group by grouping sets ((a,b), (a,c));
-- 预期结果：查询能够正常执行，且功能依赖列d不会被错误地置为NULL。