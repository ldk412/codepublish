-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 查询分区修剪是否生效
explain (costs off) select * from pp_arrpart where a in ('{4, 5}', '{1}');

-- 预期结果：扫描 pp_arrpart1 和 pp_arrpart2 分区