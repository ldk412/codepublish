-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试存在initPlans，无法在单个 Gather 节点下使用多个子查询
-- 预期成功

EXPLAIN (COSTS OFF)
SELECT unique1 FROM tenk1 WHERE fivethous =
	(SELECT unique1 FROM tenk1 WHERE fivethous = 1 LIMIT 1)
UNION ALL
SELECT unique1 FROM tenk1 WHERE fivethous =
	(SELECT unique2 FROM tenk1 WHERE fivethous = 1 LIMIT 1)
ORDER BY 1;