-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例37：验证 jsonb_build_object 函数对复杂值的处理
-- 用例描述：验证 jsonb_build_object 函数是否可以正确处理复杂值，包括 JSONB 对象和数组
-- Step1：验证值为 JSONB 对象
SELECT jsonb_build_object(json '{"a":1,"b":2}', 3);
-- 预期结果：返回一个 JSONB 对象，键为 '{"a":1,"b":2}"，值为 3
-- Step2：验证值为数组
SELECT jsonb_build_object('{1,2,3}'::int[], 3);
-- 预期结果：返回一个 JSONB 对象，键为 "[1,2,3]"，值为 3

