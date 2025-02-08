-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 15: 测试 BRIN 索引的排序查询
-- Step 1: 执行排序查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest ORDER BY int4col;



