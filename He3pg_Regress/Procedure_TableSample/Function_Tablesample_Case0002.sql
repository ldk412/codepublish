-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 使用 SYSTEM 采样方法，采样比例为 50%，成功
SELECT t.id FROM test_tablesample AS t TABLESAMPLE SYSTEM (50) REPEATABLE (0);

-- 使用 SYSTEM 采样方法，采样比例为 100.0/11，成功
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (100.0/11) REPEATABLE (0);

-- 使用 SYSTEM 采样方法，采样比例为 50%，成功
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (50) REPEATABLE (0);

-- 使用 BERNOULLI 采样方法，采样比例为 50%，成功
SELECT id FROM test_tablesample TABLESAMPLE BERNOULLI (50) REPEATABLE (0);

-- 使用 BERNOULLI 采样方法，采样比例为 5.5%，成功
SELECT id FROM test_tablesample TABLESAMPLE BERNOULLI (5.5) REPEATABLE (0);