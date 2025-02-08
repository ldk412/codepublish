-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 17: 测试 BRIN 索引的连接查询
-- Step 1: 创建辅助表
CREATE TABLE brintest2 AS SELECT * FROM brintest;

-- Step 2: 创建 BRIN 索引
CREATE INDEX brinidx2 ON brintest2 USING brin (int4col);

-- Step 3: 执行连接查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest JOIN brintest2 ON brintest.int4col = brintest2.int4col;




