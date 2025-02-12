-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 16：分区聚合（GROUP BY 不匹配分区键，禁用哈希聚合）

-- 分区聚合（GROUP BY 不匹配分区键，禁用哈希聚合），预期成功
EXPLAIN (COSTS OFF)
SELECT a, sum(b), avg(b), count(*) FROM pagg_tab GROUP BY 1 HAVING avg(d) < 15 ORDER BY 1, 2, 3;