-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例114：验证jsonb数组和对象的拼接操作
-- 用例描述：验证jsonb数组和对象的拼接操作是否正确处理不同类型的jsonb数据
-- Step1：拼接两个空数组
select '[]'::jsonb || '["a"]'::jsonb;
-- 预期结果：返回["a"]
-- Step2：拼接空数组和字符串
select '[]'::jsonb || '"a"'::jsonb;
-- 预期结果：返回["a"]
-- Step3：拼接两个字符串
select '"b"'::jsonb || '"a"'::jsonb;
-- 预期结果：返回["b", "a"]
-- Step4：拼接空对象和对象
select '{}'::jsonb || '{"a":"b"}'::jsonb;
-- 预期结果：返回{"a":"b"}
-- Step5：拼接空数组和对象
select '[]'::jsonb || '{"a":"b"}'::jsonb;
-- 预期结果：返回["{}","{\"a\":\"b\"}"]
-- Step6：拼接对象和空数组
select '{"a":"b"}'::jsonb || '[]'::jsonb;
-- 预期结果：返回["{\"a\":\"b\"}","{}"]

