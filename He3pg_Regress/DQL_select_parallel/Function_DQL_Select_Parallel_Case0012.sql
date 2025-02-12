-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试当目标列表中包含受限并行子句时，是否不会选择用于聚合的并行计划。

-- 预期成功
explain (costs off)
	select  sum(sp_parallel_restricted(unique1)) from tenk1
	group by(sp_parallel_restricted(unique1));