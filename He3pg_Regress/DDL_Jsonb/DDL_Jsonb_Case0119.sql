-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例119：验证jsonb对象拼接后的存储大小
-- 用例描述：验证jsonb对象拼接后的存储大小是否正确
-- Step1：验证空对象拼接后的存储大小
select pg_column_size('{}'::jsonb || '{}'::jsonb) = pg_column_size('{}'::jsonb);
-- 预期结果：返回True
-- Step2：验证对象拼接后的存储大小
select pg_column_size('{"aa":1}'::jsonb || '{"b":2}'::jsonb) = pg_column_size('{"aa":1, "b":2}'::jsonb);
-- 预期结果：返回True
-- Step3：验证对象与空对象拼接后的存储大小
select pg_column_size('{"aa":1, "b":2}'::jsonb || '{}'::jsonb) = pg_column_size('{"aa":1, "b":2}'::jsonb);
-- 预期结果：返回True
-- Step4：验证空对象与对象拼接后的存储大小
select pg_column_size('{}'::jsonb || '{"aa":1, "b":2}'::jsonb) = pg_column_size('{"aa":1, "b":2}'::jsonb);
-- 预期结果：返回True

