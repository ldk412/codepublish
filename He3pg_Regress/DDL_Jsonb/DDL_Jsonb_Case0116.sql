-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例116：验证jsonb数组和对象的拼接操作
-- 用例描述：验证jsonb数组和对象的拼接操作是否正确处理不同类型的jsonb数据
-- Step1：拼接数组和对象
select '["a", "b"]'::jsonb || '{"c":1}';
-- 预期结果：返回["a", "b", {"c":1}]
-- Step2：拼接对象和数组
select '{"c": 1}'::jsonb || '["a", "b"]';
-- 预期结果：返回[{"c":1},"a","b"]

