-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 解释查询计划，预期成功
EXPLAIN (VERBOSE, COSTS OFF)
SELECT generate_series(1, 3) AS x, generate_series(3, 6) + 1 AS y;

-- 执行查询，预期成功
SELECT generate_series(1, 3) AS x, generate_series(3, 6) + 1 AS y;
