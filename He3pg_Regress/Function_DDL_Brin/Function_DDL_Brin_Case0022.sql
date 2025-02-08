-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 22: 测试 BRIN 索引的分区表
-- Step 1: 创建分区表
CREATE TABLE brintest_part (a int, b int) PARTITION BY RANGE (a);

-- Step 2: 创建分区
CREATE TABLE brintest_part_0_10 PARTITION OF brintest_part FOR VALUES FROM (0) TO (10);
CREATE TABLE brintest_part_10_20 PARTITION OF brintest_part FOR VALUES FROM (10) TO (20);

-- Step 3: 插入数据
INSERT INTO brintest_part VALUES (5, 10), (15, 20);

-- Step 4: 创建 BRIN 索引
DROP INDEX IF EXISTS brinidx_part;
CREATE INDEX brinidx_part ON brintest_part USING brin (a);


-- Step 5: 验证索引
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part WHERE a = 5;



