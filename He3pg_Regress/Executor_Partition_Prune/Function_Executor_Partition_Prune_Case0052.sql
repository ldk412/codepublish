-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建布尔分区表及分区，预期成功
create table boolpart (a bool) partition by list (a);
create table boolpart_default partition of boolpart default;
create table boolpart_t partition of boolpart for values in ('true');
create table boolpart_f partition of boolpart for values in ('false');