-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：检查分组表达式的排序敏感性，验证在不同排序规则下的行为。

-- 检查分组表达式的排序敏感性
select v||'a', case when grouping(v||'a') = 1 then 1 else 0 end, count(*)
  from unnest(array[1,1], array['a','b']) u(i,v)
 group by rollup(i, v||'a') order by 1,3;
-- 预期结果：查询能够正常执行，且结果符合预期。