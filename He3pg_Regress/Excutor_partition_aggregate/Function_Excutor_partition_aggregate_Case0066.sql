-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 66：执行分区聚合查询

-- 执行分区聚合查询，预期成功
SELECT x, sum(y), avg(y), count(*) FROM pagg_tab_para GROUP BY x HAVING avg(y) < 7 ORDER BY 1, 2, 3;