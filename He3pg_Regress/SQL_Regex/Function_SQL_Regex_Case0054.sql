-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例54：测试正则表达式模式转换为可索引条件，成功
EXPLAIN (COSTS OFF) SELECT * FROM pg_proc WHERE proname ~ '^abc+d';
-- 预期结果：Index Scan using pg_proc_proname_args_nsp_index on pg_proc
--           Index Cond: ((proname >= 'abc'::name) AND (proname < 'abd'::name))
--           Filter: (proname ~ '^abc+d'::text)

