-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例13：验证输入金额的边界值
-- 用例描述：验证输入金额的边界值，包括正数和负数的最大值和最小值
-- Step1：正数
SELECT '1234567890'::money;
-- Step2：正数
SELECT '12345678901234567'::money;
-- Step3：正数
SELECT '123456789012345678'::money;
-- Step4：正数最大值
SELECT '9223372036854775807'::money;
-- Step5：负数
SELECT '-12345'::money;
-- Step6：负数
SELECT '-1234567890'::money;
-- Step7：负数
SELECT '-12345678901234567'::money;
-- Step8：负数
SELECT '-123456789012345678'::money;
-- Step9：负数最小值
SELECT '-9223372036854775808'::money;
-- 预期结果：所有查询均成功执行，返回相应的金额值

