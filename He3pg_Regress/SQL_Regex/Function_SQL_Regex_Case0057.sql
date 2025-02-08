-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例57：测试正则表达式模式转换为可索引条件，成功
EXPLAIN (COSTS OFF) SELECT * FROM pg_proc WHERE proname ~ '^(abc)?d';
-- 预期结果：Seq Scan on pg_proc
--           Filter: (proname ~ '^(abc)?d'::text)

