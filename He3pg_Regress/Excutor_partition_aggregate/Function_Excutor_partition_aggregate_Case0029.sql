-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 29：执行分区聚合查询

-- 执行分区聚合查询，预期成功
SELECT t1.x, sum(t1.y), count(t1) FROM pagg_tab1 t1, pagg_tab2 t2 WHERE t1.x = t2.y GROUP BY t1.x ORDER BY 1, 2, 3;