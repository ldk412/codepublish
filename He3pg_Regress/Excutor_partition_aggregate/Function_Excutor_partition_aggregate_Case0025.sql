-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 25：分区聚合（ORDERED SET，GROUP BY 不匹配分区键）

-- 分区聚合（ORDERED SET，GROUP BY 不匹配分区键），预期失败
EXPLAIN (COSTS OFF)
SELECT a, sum(b order by a) FROM pagg_tab GROUP BY a ORDER BY 1, 2;