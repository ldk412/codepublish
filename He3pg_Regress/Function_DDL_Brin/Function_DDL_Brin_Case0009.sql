-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 9: 测试 BRIN 索引的范围查询
-- Step 1: 执行范围查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest WHERE int4col BETWEEN 100 AND 200;




