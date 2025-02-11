-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 55：分区聚合（多级分区，GROUP BY 不匹配分区键）

-- 分区聚合（多级分区，GROUP BY 不匹配分区键），预期成功
EXPLAIN (COSTS OFF)
SELECT a, sum(b), count(*) FROM pagg_tab_ml GROUP BY a HAVING avg(b) < 3 ORDER BY 1, 2, 3;