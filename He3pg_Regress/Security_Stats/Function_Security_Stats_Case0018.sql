-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述18：清理测试数据
-- 预期结果：成功
DROP TABLE trunc_stats_test, trunc_stats_test1, trunc_stats_test2, trunc_stats_test3, trunc_stats_test4;
DROP TABLE prevstats;
--用例场景总结