-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 19：执行分区聚合查询

-- 执行分区聚合查询，预期成功
SELECT c FROM pagg_tab GROUP BY c ORDER BY 1;