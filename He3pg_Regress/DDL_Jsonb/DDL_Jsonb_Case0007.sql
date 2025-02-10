-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例7：验证JSONB通过JSON生成器的传递
-- 用例描述：验证JSONB通过JSON生成器时是否被正确处理
-- Step1：验证数组到JSON的转换
SELECT array_to_json(ARRAY [jsonb '{"a":1}', jsonb '{"b":[2,3]}']);

