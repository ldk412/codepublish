-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：测试更多的重扫描逻辑，验证GROUP BY和LATERAL子查询的行为。


-- 当没有空的分组集时，重扫描逻辑会改变，因此也测试这种情况：
select * from (values (1),(2)) v(a) left join lateral (select v.a, four, ten, count(*) from onek group by grouping sets(four,ten)) s on true order by v.a,four,ten;

-- 预期结果：查询能够正常执行，且结果符合预期。