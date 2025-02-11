-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：测试简单的重扫描逻辑，验证GROUPING SETS在子查询中的行为。

-- 简单的重扫描测试
select a, b, sum(v.x)
  from (values (1),(2)) v(x), gstest_data(v.x)
 group by grouping sets (a,b)
 order by 1, 2, 3;


-- 预期结果：查询能够正常执行，且结果符合预期。