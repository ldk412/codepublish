-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 39：执行分区聚合查询

-- 执行分区聚合查询，预期成功
SELECT a.x, sum(b.x) FROM pagg_tab1 a FULL OUTER JOIN pagg_tab2 b ON a.x = b.y GROUP BY a.x ORDER BY 1 NULLS LAST;