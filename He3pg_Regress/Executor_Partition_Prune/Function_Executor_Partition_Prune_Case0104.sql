-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试创建分区表，预期成功
create table ab (a int not null, b int not null) partition by list (a);