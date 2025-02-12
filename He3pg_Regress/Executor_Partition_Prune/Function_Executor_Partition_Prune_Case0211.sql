-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建表并分区
drop table if exists listp;
create table listp (a int, b int) partition by list (a);
create table listp1 partition of listp for values in(1);
create table listp2 partition of listp for values in(2);

-- 禁用分区修剪，启用约束排除
set enable_partition_pruning to off;
set constraint_exclusion to 'on';

-- 查询约束排除是否生效
explain (costs off) select * from listp1 where a = 2;

-- 预期结果：不扫描任何分区

drop table listp;