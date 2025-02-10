-- @testpoint: Regress, Function, DDL_Int4
-- @owner: zhangwenlin

-- 测试用例7：浮点数和数值的类型转换
-- 用例描述：测试从浮点数和数值到 int4 的类型转换。
-- Step1：测试从浮点数到 int4 的类型转换
SELECT x, x::int4 AS int4_value
FROM (VALUES (-2.5::float8),
             (-1.5::float8),
             (-0.5::float8),
             (0.0::float8),
             (0.5::float8),
             (1.5::float8),
             (2.5::float8)) t(x);
-- Step2：测试从数值到 int4 的类型转换
SELECT x, x::int4 AS int4_value
FROM (VALUES (-2.5::numeric),
             (-1.5::numeric),
             (-0.5::numeric),
             (0.0::numeric),
             (0.5::numeric),
             (1.5::numeric),
             (2.5::numeric)) t(x);
-- 预期结果：类型转换成功，返回正确的结果