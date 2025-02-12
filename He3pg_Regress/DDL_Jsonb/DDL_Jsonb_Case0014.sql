-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例14：验证JSONB的相等性
-- 用例描述：验证JSONB的相等性
-- Step1：验证相等性
SELECT '{"x":"y"}'::jsonb = '{"x":"y"}'::jsonb;
SELECT '{"x":"y"}'::jsonb = '{"x":"z"}'::jsonb;

