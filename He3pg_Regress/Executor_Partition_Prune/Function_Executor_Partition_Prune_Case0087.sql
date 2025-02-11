-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 测试删除分区表，预期成功
drop table if exists lp, coll_pruning, rlp, mc3p, mc2p, boolpart, boolrangep, rp, coll_pruning_multi, like_op_noprune, lparted_by_int2, rparted_by_int2;