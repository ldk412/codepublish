-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 51：执行分区聚合查询

-- 执行分区聚合查询，预期成功
SELECT a, c, sum(b), avg(c), count(*) FROM pagg_tab_m GROUP BY (a+b)/2, 2, 1 HAVING sum(b) = 50 AND avg(c) > 25 ORDER BY 1, 2, 3;