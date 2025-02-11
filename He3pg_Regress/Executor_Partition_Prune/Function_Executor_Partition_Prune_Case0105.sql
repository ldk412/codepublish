-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试创建分区，预期成功
create table ab_a2 partition of ab for values in(2) partition by list (b);