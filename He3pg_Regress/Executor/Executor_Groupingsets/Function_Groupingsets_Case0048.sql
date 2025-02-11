-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：测试更多的重扫描逻辑，验证GROUP BY和LATERAL子查询的行为。

-- 当没有空的分组集时，重扫描逻辑会改变，因此也测试这种情况：
select array(select row(v.a,s1.*) from (select two,four, count(*) from onek group by grouping sets(two,four) order by two,four) s1) from (values (1),(2)) v(a);

-- 预期结果：查询能够正常执行，且结果符合预期。