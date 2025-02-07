-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述10：测试回滚 TRUNCATE
-- 预期结果：成功
BEGIN;
INSERT INTO trunc_stats_test4 DEFAULT VALUES;
INSERT INTO trunc_stats_test4 DEFAULT VALUES;
TRUNCATE trunc_stats_test4;
INSERT INTO trunc_stats_test4 DEFAULT VALUES;
ROLLBACK;