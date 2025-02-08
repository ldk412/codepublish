-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 8：验证使用预处理语句的并行计划
-- 预期结果：成功
PREPARE prep_stmt AS SELECT length(stringu1) FROM tenk1 GROUP BY length(stringu1);
EXPLAIN (COSTS OFF) CREATE TABLE parallel_write AS EXECUTE prep_stmt;