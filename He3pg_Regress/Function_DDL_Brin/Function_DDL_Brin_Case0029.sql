-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 29: 测试 BRIN 索引的分区表非选择性查询
-- Step 1: 执行非选择性查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part;


