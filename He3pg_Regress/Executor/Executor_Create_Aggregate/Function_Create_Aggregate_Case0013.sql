-- @testpoint: Regress, Function, Create_Aggregate
-- @owner: zhangwenlin
-- 创建测试数据，创建SCHEMA aggregate_test
DROP SCHEMA IF EXISTS aggregate_test CASCADE;
CREATE SCHEMA aggregate_test;

-- 设置搜索路径
SET search_path = aggregate_test;

-- 无效：错误的并行安全标记（失败）
-- PostgreSQL中parallel参数的值应为'safe'、'restricted'或'dangerous'，'pear'是无效值[^5^]
-- CREATE AGGREGATE mysum (int)
-- (
--     stype = int,
--     sfunc = int4pl,
--     parallel = pear
-- );

-- 无效：非严格反向函数与严格正向函数（失败）
-- PostgreSQL中，如果正向函数是严格（strict）的，反向函数也必须是严格（strict）的[^5^]
CREATE FUNCTION float8mi_n(float8, float8) RETURNS float8 AS
$$ SELECT $1 - $2; $$
    LANGUAGE SQL;

-- CREATE AGGREGATE invalidsumdouble (float8)
--     (
--     stype = float8,
--     sfunc = float8pl,
--     mstype = float8,
--     msfunc = float8pl,
--     minvfunc = float8mi_n
--     );--fail

-- 无效：返回类型不匹配（失败）
-- PostgreSQL中，聚合函数的反向函数的返回类型必须与聚合状态类型（stype）一致[^5^]
CREATE FUNCTION float8mi_int(float8, float8) RETURNS float8 AS
$$ SELECT CAST($1 - $2 AS float8); $$
    LANGUAGE SQL;

-- CREATE AGGREGATE wrongreturntype (float8)
--     (
--     stype = float8,
--     sfunc = float8pl,
--     mstype = float8,
--     msfunc = float8pl,
--     minvfunc = float8mi_int
--     );--fail

-- 无效：非小写引用标识符（失败）
-- PostgreSQL中，标识符（如函数名、类型名等）默认是小写的，大写或混合大小写的标识符需要使用双引号[^5^]
-- CREATE AGGREGATE case_agg(float8)(
--     stype = internal,
--     sfunc = ordered_set_transition,
--     finalfunc = percentile_disc_final,
--     finalfunc_extra = true,
--     finalfunc_modify = read_write,
--     parallel = safe
-- );--fail

-- 清理测试环境
DROP SCHEMA aggregate_test CASCADE;