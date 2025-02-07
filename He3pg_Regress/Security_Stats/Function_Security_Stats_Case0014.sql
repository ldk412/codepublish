-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述14：检查统计信息
-- 预期结果：成功
SELECT relname, n_tup_ins, n_tup_upd, n_tup_del, n_live_tup, n_dead_tup
FROM pg_stat_user_tables
WHERE relname LIKE 'trunc_stats_test%' ORDER BY relname;