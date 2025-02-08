-- @testpoint: Regress, Function, Create_Aggregate
-- @owner: zhangwenlin
-- 创建测试数据,创建SCHEMA aggregate_test;
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;
-- 设置搜索路径
SET search_path = aggregate_test;
-- 创建有序集合聚合函数（成功）
CREATE AGGREGATE my_percentile_disc(float8 ORDER BY anyelement) (
    stype = internal,
    sfunc = ordered_set_transition,
    finalfunc = percentile_disc_final,
    finalfunc_extra = true,
  finalfunc_modify = read_write
);

CREATE AGGREGATE my_rank(VARIADIC "any" ORDER BY VARIADIC "any") (
    stype = internal,
    sfunc = ordered_set_transition_multi,
    finalfunc = rank_final,
    finalfunc_extra = true,
  hypothetical
);

-- 重命名聚合函数（成功）
ALTER AGGREGATE my_percentile_disc(float8 ORDER BY anyelement)
    RENAME TO test_percentile_disc;

ALTER AGGREGATE my_rank(VARIADIC "any" ORDER BY VARIADIC "any")
    RENAME TO test_rank;
-- 验证聚合函数（成功）
\da test_*

-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;

