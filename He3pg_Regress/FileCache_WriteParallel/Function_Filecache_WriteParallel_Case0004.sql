-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 4：验证 SELECT INTO 的并行计划
-- 预期结果：成功
EXPLAIN (COSTS OFF) SELECT length(stringu1) INTO parallel_write
    FROM tenk1 GROUP BY length(stringu1);