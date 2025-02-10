-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例68：验证 jsonb_populate_record 函数对自定义类型 jsbrec_i_not_null 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jsbrec_i_not_null 的字段
-- Step1：验证填充整数字段
SELECT i FROM jsonb_populate_record(NULL::jsbrec_i_not_null, '{"x": 43.2}') q;
-- 预期结果：返回 NULL，因为字段 i 是 NOT NULL 的，而 JSONB 中没有对应的值
-- Step2：验证填充整数字段，提供有效值
SELECT i FROM jsonb_populate_record(NULL::jsbrec_i_not_null, '{"i": null}') q;
-- 预期结果：返回 NULL，字段 i 被设置为 NULL
-- Step3：验证填充整数字段，提供有效值
SELECT i FROM jsonb_populate_record(NULL::jsbrec_i_not_null, '{"i": 12345}') q;
-- 预期结果：返回 12345，字段 i 被正确填充

