-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 带有退化的 ORDER BY 的 SRF，预期成功
EXPLAIN (VERBOSE, COSTS OFF)
SELECT 'foo' AS f, generate_series(1, 2) AS g FROM few ORDER BY 1;
SELECT 'foo' AS f, generate_series(1, 2) AS g FROM few ORDER BY 1;