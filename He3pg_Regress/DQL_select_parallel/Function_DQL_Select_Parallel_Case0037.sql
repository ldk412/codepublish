-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 增加并行查询测试的覆盖范围
-- 预期成功
begin;
SAVEPOINT settings; -- 创建一个保存点，用于后续回滚设置
SET LOCAL force_parallel_mode = 1; -- 在本地强制启用并行模式
EXPLAIN (analyze, timing off, summary off, costs off) SELECT * FROM tenk1; -- 解释查询计划并执行查询
ROLLBACK TO SAVEPOINT settings; -- 回滚到保存点，恢复之前的设置