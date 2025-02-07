-- @testpoint: Regress, Function, Security_Stats2
-- @owner: wuxiaofeng 
-- 预期结果：成功
SELECT pg_get_statisticsobjdef(oid) FROM pg_statistic_ext WHERE stxname = 'ab1_a_b_stats';
DROP STATISTICS regress_schema_2.ab1_a_b_stats;