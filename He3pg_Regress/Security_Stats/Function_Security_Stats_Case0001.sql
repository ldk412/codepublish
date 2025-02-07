-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述1：检查 track_counts 参数
-- 预期结果：成功
SHOW track_counts;

-- 设置查询计划参数
-- 预期结果：成功
SET enable_seqscan TO on;
SET enable_indexscan TO on;
SET enable_indexonlyscan TO off;