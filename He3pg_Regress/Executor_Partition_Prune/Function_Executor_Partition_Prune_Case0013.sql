-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 创建分区表（带排序规则）并查询，预期成功
create table coll_pruning (a text collate "C") partition by list (a);
create table coll_pruning_a partition of coll_pruning for values in ('a');
create table coll_pruning_b partition of coll_pruning for values in ('b');
create table coll_pruning_def partition of coll_pruning default;

explain (costs off) select * from coll_pruning where a collate "C" = 'a' collate "C";