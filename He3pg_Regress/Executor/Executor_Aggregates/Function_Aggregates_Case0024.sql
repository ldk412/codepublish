-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 

DROP TYPE IF EXISTS avg_state CASCADE ;
-- 创建自定义聚合函数状态类型 avg_state，成功
CREATE TYPE avg_state AS (total bigint, count bigint);

-- 创建自定义聚合函数的转换函数 avg_transfn，成功
CREATE OR REPLACE FUNCTION avg_transfn(state avg_state, n int) RETURNS avg_state AS $$
DECLARE
    new_state avg_state;
BEGIN
    RAISE NOTICE 'avg_transfn called with %', n;
    IF state IS NULL THEN
        IF n IS NOT NULL THEN
            new_state.total := n;
            new_state.count := 1;
            RETURN new_state;
        END IF;
        RETURN NULL;
    ELSIF n IS NOT NULL THEN
        state.total := state.total + n;
        state.count := state.count + 1;
        RETURN state;
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- 创建自定义聚合函数的最终函数 avg_finalfn，成功
CREATE FUNCTION avg_finalfn(state avg_state) RETURNS float8 AS $$
BEGIN
    IF state IS NULL THEN
        RETURN NULL;
    ELSE
        RETURN state.total / state.count;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- 创建自定义聚合函数的最终函数 sum_finalfn，成功
CREATE FUNCTION sum_finalfn(state avg_state) RETURNS int4 AS $$
BEGIN
    IF state IS NULL THEN
        RETURN NULL;
    ELSE
        RETURN state.total;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- 创建自定义聚合函数 my_avg，成功
CREATE AGGREGATE my_avg(int4) (
    SFUNC = avg_transfn,
    STYPE = avg_state,
    FINALFUNC = avg_finalfn
    );

-- 创建自定义聚合函数 my_sum，成功
CREATE AGGREGATE my_sum(int4) (
    SFUNC = avg_transfn,
    STYPE = avg_state,
    FINALFUNC = sum_finalfn
    );

-- 测试聚合函数状态共享，成功
SELECT my_avg(one), my_avg(one) FROM (VALUES (1), (3)) t(one);

-- 测试聚合函数状态共享，成功
SELECT my_avg(one), my_sum(one) FROM (VALUES (1), (3)) t(one);

-- 测试聚合函数状态共享，成功
SELECT my_avg(DISTINCT one), my_sum(DISTINCT one) FROM (VALUES (1), (3), (1)) t(one);

-- 测试聚合函数状态共享，预期失败（DISTINCT 不匹配）
SELECT my_avg(DISTINCT one), my_sum(one) FROM (VALUES (1), (3)) t(one); -- fail

-- 测试聚合函数状态共享，预期失败（FILTER 不匹配）
SELECT my_avg(one) FILTER (WHERE one > 1), my_sum(one) FROM (VALUES (1), (3)) t(one); -- fail

-- 测试聚合函数状态共享，预期失败（输入列不匹配）
SELECT my_avg(one), my_sum(two) FROM (VALUES (1, 2), (3, 4)) t(one, two); -- fail

-- 测试有序集合聚合函数状态共享，成功
SELECT
            percentile_cont(0.5) WITHIN GROUP (ORDER BY a),
            percentile_disc(0.5) WITHIN GROUP (ORDER BY a)
FROM (VALUES (1::float8), (3), (5), (7)) t(a);

-- 测试有序集合聚合函数状态共享，成功
SELECT
            percentile_cont(0.25) WITHIN GROUP (ORDER BY a),
            percentile_disc(0.5) WITHIN GROUP (ORDER BY a)
FROM (VALUES (1::float8), (3), (5), (7)) t(a);

-- 测试有序集合聚合函数状态共享，预期失败（函数不匹配）
SELECT
            rank(4) WITHIN GROUP (ORDER BY a),
            dense_rank(4) WITHIN GROUP (ORDER BY a)
FROM (VALUES (1), (3), (5), (7)) t(a); -- fail

-- 创建自定义聚合函数 my_sum_init，成功
CREATE AGGREGATE my_sum_init(int4) (
    STYPE = avg_state,
    SFUNC = avg_transfn,
    FINALFUNC = sum_finalfn,
    INITCOND = '(10,0)'
    );

-- 创建自定义聚合函数 my_avg_init，成功
CREATE AGGREGATE my_avg_init(int4) (
    STYPE = avg_state,
    SFUNC = avg_transfn,
    FINALFUNC = avg_finalfn,
    INITCOND = '(10,0)'
    );

-- 创建自定义聚合函数 my_avg_init2，成功
CREATE AGGREGATE my_avg_init2(int4) (
    STYPE = avg_state,
    SFUNC = avg_transfn,
    FINALFUNC = avg_finalfn,
    INITCOND = '(4,0)'
    );

-- 测试聚合函数状态共享，成功
SELECT my_sum_init(one), my_avg_init(one) FROM (VALUES (1), (3)) t(one);

-- 测试聚合函数状态共享，预期失败（INITCOND 不匹配）
SELECT my_sum_init(one), my_avg_init2(one) FROM (VALUES (1), (3)) t(one); -- fail

-- 回滚事务，成功
ROLLBACK;