-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 在工作进程中引发可能的异常并回滚
-- 预期成功

begin;
SAVEPOINT settings; -- 创建一个保存点，用于后续回滚设置
SET LOCAL force_parallel_mode = 1; -- 在本地强制启用并行模式
select stringu1::int2 from tenk1 where unique1 = 1; -- 执行一个可能在并行工作进程中失败的查询
ROLLBACK TO SAVEPOINT settings; -- 回滚到保存点，恢复之前的设置