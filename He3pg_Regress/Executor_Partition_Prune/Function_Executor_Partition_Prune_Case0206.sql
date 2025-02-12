-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
drop table if exists pp_lp;
-- 创建表并分区
create table pp_lp (a int, value int) partition by list (a);
create table pp_lp1 partition of pp_lp for values in(1);
create table pp_lp2 partition of pp_lp for values in(2);

-- 查询分区修剪是否生效
explain (costs off) select * from pp_lp where a = 1;

-- 禁用分区修剪
set enable_partition_pruning = off;

-- 查询分区修剪是否被禁用
explain (costs off) select * from pp_lp where a = 1;

-- 预期结果：扫描所有分区