-- @testpoint: Regress, Function, Filecache_WriteParallel
-- @owner: wuxiaofeng 
-- 用例描述 10：回滚事务
-- 预期结果：成功
ROLLBACK;
Drop Table if exists tenk1;