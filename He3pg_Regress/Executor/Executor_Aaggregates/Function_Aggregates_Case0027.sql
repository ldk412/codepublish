-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 开始事务，成功
BEGIN ISOLATION LEVEL REPEATABLE READ;

-- 创建自定义聚合函数的组合函数 balkifnull，成功
CREATE FUNCTION balkifnull(int8, int8)
RETURNS int8
PARALLEL SAFE
STRICT
LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NULL THEN
       RAISE 'erroneously called with NULL argument';
    END IF;
    RETURN NULL;
END$$;

-- 创建自定义聚合函数 balk，成功
CREATE AGGREGATE balk(int4)
(
    SFUNC = int4_sum(int8, int4),
    STYPE = int8,
    COMBINEFUNC = balkifnull(int8, int8),
    PARALLEL = SAFE,
    INITCOND = '0'
);

-- 强制使用并行查询，成功
ALTER TABLE tenk1 set (parallel_workers = 4);
SET LOCAL parallel_setup_cost=0;
SET LOCAL max_parallel_workers_per_gather=4;

-- 解释查询计划，成功
EXPLAIN (COSTS OFF) SELECT balk(hundred) FROM tenk1;

-- 执行查询，预期失败（组合函数返回 NULL）
SELECT balk(hundred) FROM tenk1;

-- 回滚事务，成功
ROLLBACK;