-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 9：执行预处理语句并验证数据
-- 预期结果：成功
CREATE TABLE parallel_write AS EXECUTE prep_stmt;
DROP TABLE parallel_write;