-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试创建子分区，预期成功
create table ab_a2_b1 partition of ab_a2 for values in (1);
create table ab_a2_b2 partition of ab_a2 for values in (2);
create table ab_a2_b3 partition of ab_a2 for values in (3);