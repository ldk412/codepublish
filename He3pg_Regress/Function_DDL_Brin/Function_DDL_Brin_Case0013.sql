-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 13: 测试 BRIN 索引的非选择性查询
-- Step 1: 执行非选择性查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest;



