-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 解释查询计划，预期成功
EXPLAIN (VERBOSE, COSTS OFF)
SELECT generate_series(1, 3) AS x, generate_series(1, 3) + 1 AS xp1;

-- 执行查询，预期成功
SELECT generate_series(1, 3) AS x, generate_series(1, 3) + 1 AS xp1;

-- 解释查询计划，预期成功
EXPLAIN (VERBOSE, COSTS OFF)
SELECT generate_series(1, 3) + 1 ORDER BY generate_series(1, 3);

-- 执行查询，预期成功
SELECT generate_series(1, 3) + 1 ORDER BY generate_series(1, 3);
