-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例76：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 c 的处理
-- Step1：验证填充字段 c 为 NULL
SELECT c FROM jsonb_populate_record(NULL::jsbrec, '{"c": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充字段 c 为字符串
SELECT c FROM jsonb_populate_record(NULL::jsbrec, '{"c": "aaa"}') q;
-- 预期结果：返回 "aaa"，字段 c 被正确填充为字符串
-- Step3：验证填充字段 c 为长度为10的字符串
SELECT c FROM jsonb_populate_record(NULL::jsbrec, '{"c": "aaaaaaaaaa"}') q;
-- 预期结果：返回 "aaaaaaaaaa"，字段 c 被正确填充为长度为10的字符串
-- Step4：验证填充字段 c 为长度超过10的字符串
SELECT c FROM jsonb_populate_record(NULL::jsbrec, '{"c": "aaaaaaaaaaaaa"}') q;
-- 预期结果：返回 "aaaaaaaaaaaaa"，字段 c 被正确填充为长度超过10的字符串

