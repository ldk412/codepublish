-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 10：多列 GROUP BY（顺序颠倒）

-- 多列 GROUP BY（顺序颠倒），预期成功
EXPLAIN (COSTS OFF)
SELECT a, c, count(*) FROM pagg_tab GROUP BY c, a;