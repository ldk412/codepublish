-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 测试 gin_fuzzy_search_limit 参数，预期成功
SET gin_fuzzy_search_limit = 1000;
EXPLAIN (COSTS OFF)
SELECT count(*) > 0 AS ok FROM gin_test_tbl WHERE i @> array[1];
SELECT count(*) > 0 AS ok FROM gin_test_tbl WHERE i @> array[1];
RESET gin_fuzzy_search_limit;