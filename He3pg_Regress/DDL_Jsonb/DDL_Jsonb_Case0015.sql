-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例15：验证JSONB的不等性
-- 用例描述：验证JSONB的相不等性
-- Step1：验证不等性
SELECT '{"x":"y"}'::jsonb <> '{"x":"y"}'::jsonb;
SELECT '{"x":"y"}'::jsonb <> '{"x":"z"}'::jsonb;

