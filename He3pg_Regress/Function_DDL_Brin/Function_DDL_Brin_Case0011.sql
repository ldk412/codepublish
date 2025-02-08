-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 11: 测试 BRIN 索引的多列查询
-- Step 1: 执行多列查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest WHERE int4col = 150 AND textcol LIKE '%test%';




