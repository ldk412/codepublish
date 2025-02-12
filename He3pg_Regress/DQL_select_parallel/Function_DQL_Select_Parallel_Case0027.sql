-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试在禁用并行领导者参与的情况下进行Gather Merge（聚集合并）操作。
set parallel_leader_participation = off; -- 禁用并行领导者参与

-- 解释查询计划，关闭成本信息
explain (costs off)
   select count(*) from tenk1 group by twenty;

-- 执行查询并返回结果，预期成功
select count(*) from tenk1 group by twenty;

-- 恢复默认的并行领导者参与设置
reset parallel_leader_participation;