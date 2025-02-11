-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 11：多列 GROUP BY（目标列表顺序颠倒）

-- 多列 GROUP BY（目标列表顺序颠倒），预期成功
EXPLAIN (COSTS OFF)
SELECT c, a, count(*) FROM pagg_tab GROUP BY a, c;