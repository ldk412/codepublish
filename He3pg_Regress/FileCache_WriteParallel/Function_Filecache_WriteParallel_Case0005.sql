-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 5：执行 SELECT INTO 并验证数据
-- 预期结果：成功
SELECT length(stringu1) INTO parallel_write
    FROM tenk1 GROUP BY length(stringu1);
DROP TABLE parallel_write;