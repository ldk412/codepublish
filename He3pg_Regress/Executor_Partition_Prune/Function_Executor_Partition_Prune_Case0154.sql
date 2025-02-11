-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试插入数据到分区表，预期成功
insert into tbl1 values (1001), (1010), (1011);