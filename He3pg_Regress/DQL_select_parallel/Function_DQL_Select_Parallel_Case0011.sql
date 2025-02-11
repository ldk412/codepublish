-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试当分组表达式在目标列表中时的并行计划。
-- 预期：成功
explain (costs off)
	select length(stringu1) from tenk1 group by length(stringu1);
select length(stringu1) from tenk1 group by length(stringu1);

explain (costs off)
	select stringu1, count(*) from tenk1 group by stringu1 order by stringu1;