-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 在视图上使用采样方法，预期失败
SELECT id FROM test_tablesample_v1 TABLESAMPLE BERNOULLI (1);--fail

-- 向视图中插入数据，预期失败
INSERT INTO test_tablesample_v1 VALUES(1);--fail