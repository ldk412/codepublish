-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 3：创建表并验证数据
-- 预期结果：成功
CREATE TABLE parallel_write AS
    SELECT length(stringu1) FROM tenk1 GROUP BY length(stringu1);
DROP TABLE parallel_write;