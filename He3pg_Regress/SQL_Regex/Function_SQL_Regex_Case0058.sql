-- @testpoint: Regress, Function, SQL_Regex
-- @owner: zhangrongzhen 
-- 测试用例58：测试正则表达式模式转换为可索引条件，成功
EXPLAIN (COSTS OFF) SELECT * FROM pg_proc WHERE proname ~ '^abcd(x|(?=\w\w)q)';
-- 预期结果：Index Scan using pg_proc_proname_args_nsp_index on pg_proc
--           Index Cond: ((proname >= 'abcd'::name) AND (proname < 'abce'::name))
--           Filter: (proname ~ '^abcd(x|(?=\w\w)q)'::text)

