-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 使用不存在的采样方法 FOOBAR，预期失败
SELECT id FROM test_tablesample TABLESAMPLE FOOBAR (1);

-- 使用 NULL 作为采样比例，预期失败
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (NULL);

-- 使用 NULL 作为 REPEATABLE 参数，预期失败
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (50) REPEATABLE (NULL);

-- 使用负数作为采样比例，预期失败
SELECT id FROM test_tablesample TABLESAMPLE BERNOULLI (-1);

-- 使用大于 100 的采样比例，预期失败
SELECT id FROM test_tablesample TABLESAMPLE BERNOULLI (200);

-- 使用负数作为采样比例，预期失败
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (-1);

-- 使用大于 100 的采样比例，预期失败
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (200);