-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 使用 SYSTEM 采样方法，采样比例为 100%，成功
SELECT count(*) FROM test_tablesample TABLESAMPLE SYSTEM (100);

-- 使用 SYSTEM 采样方法，采样比例为 100%，指定不同的 REPEATABLE 值，成功
SELECT count(*) FROM test_tablesample TABLESAMPLE SYSTEM (100) REPEATABLE (1+2);

-- 使用 SYSTEM 采样方法，采样比例为 100%，指定不同的 REPEATABLE 值，成功
SELECT count(*) FROM test_tablesample TABLESAMPLE SYSTEM (100) REPEATABLE (0.4);