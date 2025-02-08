-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 25: 测试 BRIN 索引的分区表范围查询
-- Step 1: 执行范围查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part WHERE a BETWEEN 5 AND 10;



