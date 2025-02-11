-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 13：执行无数据的分区聚合查询

-- 执行无数据的分区聚合查询，预期成功
SELECT c, sum(a) FROM pagg_tab WHERE 1 = 2 GROUP BY c;