-- @testpoint: Regress, Function, Security_Stats2
-- @owner: wuxiaofeng 
-- 用例描述1：设置查询计划参数
-- 预期结果：成功
SET max_parallel_workers = 0;
SET max_parallel_workers_per_gather = 0;
SET work_mem = '128kB';