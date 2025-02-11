-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建临时表并分区
create temp table pp_temp_parent (a int) partition by list (a);
create temp table pp_temp_part_1 partition of pp_temp_parent for values in (1);
create temp table pp_temp_part_def partition of pp_temp_parent default;

-- 查询分区修剪是否生效
explain (costs off) select * from pp_temp_parent where a = 2;

-- 预期结果：仅扫描默认分区