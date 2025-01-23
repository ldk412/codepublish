-- @testpoint: 修改query_dop，explain performance prepare smp计划,执行成功,不发生core
-- @owner: fanfada

--step1:创建表并插入数据,插入数据 expect:成功
create table t_explain_test_0089(col1 int, col2 int);
insert into t_explain_test_0089 values(1,1),(2,2);

-- Step 1: 如果已经存在，则释放已有的准备语句
DEALLOCATE t_test_prepare_072;

-- Step 2: 设置并行查询的最大工作进程数为 2
SET max_parallel_workers_per_gather = 2;

-- Step 3: 创建准备好的查询语句
PREPARE t_test_prepare_072 AS
    SELECT count(*) FROM t_explain_test_0089;

-- Step 4: 执行 EXPLAIN 分析（查看执行计划）
EXPLAIN ANALYZE EXECUTE t_test_prepare_072;

-- Step 5: 修改并行查询的最大工作进程数为 3
SET max_parallel_workers_per_gather = 3;

-- Step 6: 再次执行 EXPLAIN 分析，查看并行执行效果
EXPLAIN ANALYZE EXECUTE t_test_prepare_072;

--step6:清理环境 expect:成功
drop table t_explain_test_0089;
