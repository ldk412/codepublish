-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例2：验证JSONB数字的合法性
-- 用例描述：验证JSONB数字的合法性，包括正确和错误的数字格式
-- Step1：验证整数
SELECT '1'::jsonb; -- OK，整数是合法的
-- Step2：验证零
SELECT '0'::jsonb; -- OK，零是合法的
-- Step3：验证以零开头的数字
SELECT '01'::jsonb; -- ERROR，以零开头的数字不合法
-- Step4：验证小数
SELECT '0.1'::jsonb; -- OK，小数是合法的
-- Step5：验证大整数
SELECT '9223372036854775808'::jsonb; -- OK，即使超出int8范围的数字也是合法的
-- Step6：验证科学计数法
SELECT '1e100'::jsonb; -- OK，科学计数法是合法的
-- Step7：验证包含非法字符的数字
SELECT '1f2'::jsonb; -- ERROR，非法字符
SELECT '0.x1'::jsonb; -- ERROR，非法字符
SELECT '1.3ex100'::jsonb; -- ERROR，非法字符

