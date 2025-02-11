-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 21：执行分区聚合查询

-- 执行分区聚合查询，预期成功
SELECT a FROM pagg_tab WHERE a < 3 GROUP BY a ORDER BY 1;