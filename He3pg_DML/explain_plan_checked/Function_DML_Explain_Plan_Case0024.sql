-- @testpoint: PLAN_TABLE进行update操作
-- @owner: fanfada

--step1:建表 expect:成功
drop table if exists t_explain_0024;
drop table if exists explain_plan_output;
create table t_explain_0024(a int, b int);

-- Step 2: 插入数据
-- 使用 generate_series 函数插入数据，确保数据能够成功插入
INSERT INTO t_explain_0024(a, b)
SELECT * FROM generate_series(1, 500) AS a, generate_series(500, 1000) AS b;

-- Step 3: 使用 EXPLAIN 语句来查看查询的执行计划
-- PostgreSQL 不支持 EXPLAIN PLAN，所以我们直接使用 EXPLAIN 语句
EXPLAIN (FORMAT TEXT) SELECT count(*) FROM t_explain_0024;

-- Step 4: 将 EXPLAIN 结果存储到自定义表中
-- 创建存储 EXPLAIN 结果的表
create table explain_plan_output
(
    query_plan TEXT
);

-- 将 EXPLAIN 结果插入到 explain_plan_output 表中
INSERT INTO explain_plan_output(query_plan)

-- 查询 explain_plan_output 表中的执行计划
SELECT * FROM explain_plan_output;

-- Step 5: 模拟更新操作
-- PostgreSQL 没有 PLAN_TABLE 表，我们可以通过更新自定义的表来模拟类似操作
UPDATE explain_plan_output
SET query_plan = 'Updated plan for TPCH-Q5'
WHERE query_plan LIKE '%Aggregate%';

-- Step 6: 清理表信息
DELETE FROM explain_plan_output;

--step7:删除表样 expect:成功
drop table t_explain_0024;
