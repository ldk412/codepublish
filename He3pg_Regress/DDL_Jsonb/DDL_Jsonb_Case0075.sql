-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例75：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 ta 的处理
-- Step1：验证填充字段 ta 为 NULL
SELECT ta FROM jsonb_populate_record(NULL::jsbrec, '{"ta": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充字段 ta 为整数
SELECT ta FROM jsonb_populate_record(NULL::jsbrec, '{"ta": 123}') q;
-- 预期结果：返回 123，字段 ta 被正确填充为整数
-- Step3：验证填充字段 ta 为一维数组
SELECT ta FROM jsonb_populate_record(NULL::jsbrec, '{"ta": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, "2", null, 4]，字段 ta 被正确填充为一维数组
-- Step4：验证填充字段 ta 为嵌套数组
SELECT ta FROM jsonb_populate_record(NULL::jsbrec, '{"ta": [[1, 2, 3], {"k": "v"}]}') q;
-- 预期结果：返回嵌套数组 [[1, 2, 3], {"k": "v"}]，字段 ta 被正确填充为嵌套数组

