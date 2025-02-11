-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试更复杂的分区裁剪情况，预期成功
prepare q1 (int,int,int,int) as select * from listp where b in($1,$2) and $3 <> b and $4 <> b;