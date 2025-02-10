-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例136：验证jsonb_to_tsvector函数对不同配置的处理
-- 用例描述：验证jsonb_to_tsvector函数在不同配置下的行为，包括空字符串、空对象和空数组
-- Step1：验证空字符串
SELECT jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '""');
-- 预期结果：返回空的tsvector
-- Step2：验证空对象
SELECT jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '{}');
-- 预期结果：返回空的tsvector
-- Step3：验证空数组
SELECT jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '[]');
-- 预期结果：返回空的tsvector
-- Step4：验证null值
SELECT jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, 'null');
-- 预期结果：返回空的tsvector
-- Step5：验证包含"all"和null的配置
SELECT jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '["all", null]');
-- 预期结果：返回包含所有字段的tsvector

