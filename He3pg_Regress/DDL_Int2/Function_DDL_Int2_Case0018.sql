-- @testpoint: Regress, Function, DDL_Int2
-- @owner: zhangwenlin

-- 测试用例18：验证浮点数到int2的转换
-- 用例描述：验证浮点数到int2的转换是否正确。
-- Step1：验证浮点数到int2的转换
SELECT x, x::int2 AS int2_value
FROM (VALUES (-2.5::float8),
             (-1.5::float8),
             (-0.5::float8),
             (0.0::float8),
             (0.5::float8),
             (1.5::float8),
             (2.5::float8)) t(x);
-- 预期结果：查询成功，返回满足条件的数据
测试用例19：验证numeric到int2的转换

