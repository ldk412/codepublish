-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试在没有工作进程（0 workers）且禁用并行领导者参与时的 Gather Merge（聚集合并）操作
-- 预期成功

BEGIN;
set parallel_leader_participation = off; -- 禁用并行领导者参与
explain (costs off)
   select string4 from tenk1 order by string4 limit 5;

select string4 from tenk1 order by string4 limit 5;

-- 恢复默认的并行领导者参与设置
reset parallel_leader_participation;
-- 恢复默认的最大并行工作进程设置
reset max_parallel_workers;

-- 创建保存点，用于后续回滚设置
SAVEPOINT settings;
-- 在本地强制启用并行模式
SET LOCAL force_parallel_mode = 1;
explain (costs off)
  select stringu1::int2 from tenk1 where unique1 = 1;
-- 回滚到保存点，恢复之前的设置
ROLLBACK TO SAVEPOINT settings;