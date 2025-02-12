-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 测试“罕见且频繁”搜索，预期成功
EXPLAIN (COSTS OFF)
SELECT count(*) FROM gin_test_tbl WHERE i @> array[1, 999];
SELECT count(*) FROM gin_test_tbl WHERE i @> array[1, 999];