-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 61：分区聚合（并行计算）

-- 分区聚合（并行计算），预期成功
SET min_parallel_table_scan_size TO '8kB';
SET parallel_setup_cost TO 0;

EXPLAIN (COSTS OFF)
SELECT a, sum(b), count(*) FROM pagg_tab_ml GROUP BY a HAVING avg(b) < 3 ORDER BY 1, 2, 3;