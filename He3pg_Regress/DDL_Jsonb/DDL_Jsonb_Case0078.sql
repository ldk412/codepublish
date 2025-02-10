-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例78：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 js 的处理
-- Step1：验证填充字段 js 为 NULL
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充字段 js 为布尔值
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": true}') q;
-- 预期结果：返回 true，字段 js 被正确填充为布尔值
-- Step3：验证填充字段 js 为浮点数
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": 123.45}') q;
-- 预期结果：返回 123.45，字段 js 被正确填充为浮点数
-- Step4：验证填充字段 js 为字符串
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": "123.45"}') q;
-- 预期结果：返回 "123.45"，字段 js 被正确填充为字符串
-- Step5：验证填充字段 js 为字符串
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": "abc"}') q;
-- 预期结果：返回 "abc"，字段 js 被正确填充为字符串
-- Step6：验证填充字段 js 为数组
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": [123, "123", null, {"key": "value"}]}') q;
-- 预期结果：返回数组 [123, "123", null, {"key": "value"}]，字段 js 被正确填充为数组
-- Step7：验证填充字段 js 为对象
SELECT js FROM jsonb_populate_record(NULL::jsbrec, '{"js": {"a": "bbb", "b": null, "c": 123.45}}') q;
-- 预期结果：返回对象 {"a": "bbb", "b": null, "c": 123.45}，字段 js 被正确填充为对象

