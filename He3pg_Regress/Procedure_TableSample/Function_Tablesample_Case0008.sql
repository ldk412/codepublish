-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 在采样查询中使用排序规则，成功
SELECT count(*) FROM test_tablesample TABLESAMPLE bernoulli (('1'::text < '0'::text)::int);