-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例116：验证jsonb字符串和对象的拼接操作
-- 用例描述：验证jsonb字符串和对象的拼接操作是否正确处理不同类型的jsonb数据
-- Step1：拼接字符串和对象
select '"a"'::jsonb || '{"a":1}';
-- 预期结果：返回["a",{"a":1}]
-- Step2：拼接对象和字符串
select '{"a":1}' || '"a"'::jsonb;
-- 预期结果：返回[{"a":1},"a"]

