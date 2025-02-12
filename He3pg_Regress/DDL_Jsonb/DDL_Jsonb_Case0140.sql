-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例140：验证jsonb类型的强制类型转换
-- 用例描述：验证jsonb类型到其他类型的强制转换是否正确，包括布尔值、浮点数、整数和数值类型
-- Step1：验证布尔值转换
SELECT 'true'::jsonb::bool;
-- 预期结果：返回布尔值true
-- Step2：验证空数组到布尔值的转换
SELECT '[]'::jsonb::bool;
-- 预期结果：失败，cannot cast jsonb array to type boolean
-- Step3：验证浮点数转换
SELECT '1.0'::jsonb::float;
-- 预期结果：返回浮点数1.0
-- Step4：验证包含浮点数的数组到浮点数的转换
SELECT '[1.0]'::jsonb::float;
-- 预期结果：失败，cannot cast jsonb array to type double precision
-- Step5：验证整数转换
SELECT '12345'::jsonb::int4;
-- 预期结果：返回整数12345
-- Step6：验证字符串到整数的转换（应失败）
SELECT '"hello"'::jsonb::int4;
-- 预期结果：抛出错误，无法转换
-- Step7：验证数值转换
SELECT '12345'::jsonb::numeric;
-- 预期结果：返回数值12345
-- Step8：验证空对象到数值的转换
SELECT '{}'::jsonb::numeric;
-- 预期结果：失败，cannot cast jsonb object to type numeric
-- Step9：验证浮点数到数值的转换
SELECT '12345.05'::jsonb::numeric;
-- 预期结果：返回数值12345.05
-- Step10：验证浮点数到float4的转换
SELECT '12345.05'::jsonb::float4;
-- 预期结果：返回浮点数12345.05
-- Step11：验证浮点数到float8的转换
SELECT '12345.05'::jsonb::float8;
-- 预期结果：返回浮点数12345.05
-- Step12：验证浮点数到int2的转换
SELECT '12345.05'::jsonb::int2;
-- 预期结果：返回整数12345
-- Step13：验证浮点数到int4的转换
SELECT '12345.05'::jsonb::int4;
-- 预期结果：返回整数12345
-- Step14：验证浮点数到int8的转换
SELECT '12345.05'::jsonb::int8;
-- 预期结果：返回整数12345
-- Step15：验证高精度数值到numeric的转换
SELECT '12345.0000000000000000000000000000000000000000000005'::jsonb::numeric;
-- 预期结果：返回高精度数值
-- Step16：验证高精度数值到float4的转换
SELECT '12345.0000000000000000000000000000000000000000000005'::jsonb::float4;
-- 预期结果：返回浮点数12345
-- Step17：验证高精度数值到float8的转换
SELECT '12345.0000000000000000000000000000000000000000000005'::jsonb::float8;
-- 预期结果：返回浮点数12345
-- Step18：验证高精度数值到int2的转换
SELECT '12345.0000000000000000000000000000000000000000000005'::jsonb::int2;
-- 预期结果：返回整数12345
-- Step19：验证高精度数值到int4的转换
SELECT '12345.0000000000000000000000000000000000000000000005'::jsonb::int4;
-- 预期结果：返回整数12345
-- Step20：验证高精度数值到int8的转换
SELECT '12345.0000000000000000000000000000000000000000000005'::jsonb::int8;
-- 预期结果：返回整数12345