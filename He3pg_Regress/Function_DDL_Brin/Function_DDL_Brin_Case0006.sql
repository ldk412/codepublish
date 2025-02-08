-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 6: 测试 BRIN 索引的成本估计
-- Step 1: 创建测试表并插入数据
CREATE TABLE brin_test (a INT, b INT);
INSERT INTO brin_test SELECT x/100, x%100 FROM generate_series(1,10000) x(x);

-- Step 2: 创建 BRIN 索引
CREATE INDEX brin_test_a_idx ON brin_test USING brin (a) WITH (pages_per_range = 2);
CREATE INDEX brin_test_b_idx ON brin_test USING brin (b) WITH (pages_per_range = 2);

-- Step 3: 分析表
VACUUM ANALYZE brin_test;

-- Step 4: 验证查询计划
-- 确保 BRIN 索引在数据相关性高的情况下被使用
EXPLAIN (COSTS OFF) SELECT * FROM brin_test WHERE a = 1;

-- 确保 BRIN 索引在数据相关性低的情况下不被使用
EXPLAIN (COSTS OFF) SELECT * FROM brin_test WHERE b = 1;





