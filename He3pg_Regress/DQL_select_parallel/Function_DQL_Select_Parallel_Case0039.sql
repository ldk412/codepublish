-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试与返回集合的函数（set-returning functions）的交互
begin;
SAVEPOINT settings; -- 创建一个保存点，用于后续回滚设置
-- 在一个单一的 Gather 节点下包含多个子查询
-- 必须设置 parallel_setup_cost > 0 以避免出现多个 Gather 节点
-- 在本地设置并行设置成本为 10
SET LOCAL parallel_setup_cost = 10; 
EXPLAIN (COSTS OFF)
SELECT unique1 FROM tenk1 WHERE fivethous = tenthous + 1
UNION ALL
-- 执行两个子查询并联合结果
SELECT unique1 FROM tenk1 WHERE fivethous = tenthous + 1; 
-- 回滚到保存点，恢复之前的设置
ROLLBACK TO SAVEPOINT settings; 