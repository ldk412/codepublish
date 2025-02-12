-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例77：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 ca 的处理
-- Step1：验证填充字段 ca 为 NULL
SELECT ca FROM jsonb_populate_record(NULL::jsbrec, '{"ca": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充字段 ca 为整数
SELECT ca FROM jsonb_populate_record(NULL::jsbrec, '{"ca": 123}') q;
-- 预期结果：失败，expected JSON array
-- Step3：验证填充字段 ca 为一维数组
SELECT ca FROM jsonb_populate_record(NULL::jsbrec, '{"ca": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, "2", null, 4]，字段 ca 被正确填充为一维数组
-- Step4：验证填充字段 ca 为嵌套数组
SELECT ca FROM jsonb_populate_record(NULL::jsbrec, '{"ca": ["aaaaaaaaaaaaaaaa"]}') q;
-- 预期结果：失败，value too long for type character(10)
-- Step5：验证填充字段 ca 为不规则嵌套数组
SELECT ca FROM jsonb_populate_record(NULL::jsbrec, '{"ca": [[1, 2, 3], {"k": "v"}]}') q;
-- 预期结果：失败，expected JSON array

