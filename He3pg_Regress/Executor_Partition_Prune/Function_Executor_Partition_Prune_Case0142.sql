-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 重置并行查询参数，预期成功
reset enable_hashjoin;
reset enable_mergejoin;
reset parallel_setup_cost;
reset parallel_tuple_cost;
reset min_parallel_table_scan_size;
reset max_parallel_workers_per_gather;