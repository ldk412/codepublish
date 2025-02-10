-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例113：验证jsonb数组的拼接操作
-- 用例描述：验证jsonb数组的拼接操作是否正确处理数组和元素
-- Step1：拼接两个jsonb数组
select '["a", "b"]'::jsonb || '["c"]';
-- 预期结果：返回["a", "b", "c"]
-- Step2：拼接两个jsonb数组
select '["a", "b"]'::jsonb || '["c", "d"]';
-- 预期结果：返回["a", "b", "c", "d"]
-- Step3：将字符串数组与jsonb数组进行拼接
select '["c"]' || '["a", "b"]'::jsonb;
-- 预期结果：返回["c", "a", "b"]
-- Step4：拼接jsonb数组和元素
select '["a", "b"]'::jsonb || '"c"';
-- 预期结果：返回["a", "b", "c"]
-- Step5：拼接jsonb数组和元素
select '"c"' || '["a", "b"]'::jsonb;
-- 预期结果：返回["c", "a", "b"]

