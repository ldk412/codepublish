-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例80：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 jsa 的处理
-- Step1：验证填充字段 jsa 为 NULL
SELECT jsa FROM jsonb_populate_record(NULL::jsbrec, '{"jsa": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充字段 jsa 为整数
SELECT jsa FROM jsonb_populate_record(NULL::jsbrec, '{"jsa": 123}') q;
-- 预期结果：返回 NULL，字段 jsa 是数组类型，不能直接赋值为整数
-- Step3：验证填充字段 jsa 为一维数组
SELECT jsa FROM jsonb_populate_record(NULL::jsbrec, '{"jsa": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, "2", null, 4]，字段 jsa 被正确填充为一维数组
-- Step4：验证填充字段 jsa 为嵌套数组
SELECT jsa FROM jsonb_populate_record(NULL::jsbrec, '{"jsa": ["aaa", null, [1, 2, "3", {}], { "k" : "v" }]}') q;
-- 预期结果：返回嵌套数组 ["aaa", null, [1, 2, "3", {}], { "k" : "v" }]，字段 jsa 被正确填充为嵌套数组

