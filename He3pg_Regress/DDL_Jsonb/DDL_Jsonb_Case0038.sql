-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例38：验证 jsonb_object_agg 函数对 NULL 值的处理
-- 用例描述：验证 jsonb_object_agg 函数是否可以正确处理 NULL 值
-- Step1：验证键为 NULL
SELECT jsonb_object_agg(1, NULL::jsonb);
-- 预期结果：返回一个 JSONB 对象，键为 "1"，值为 NULL
-- Step2：验证值为 NULL
SELECT jsonb_object_agg(NULL, '{"a":1}');
-- 预期结果：抛出错误，键不能为 NULL

