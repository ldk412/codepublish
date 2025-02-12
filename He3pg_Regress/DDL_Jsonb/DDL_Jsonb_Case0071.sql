-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例71：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的数组字段 ia1d 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jsbrec 的数组字段 ia1d
-- Step1：验证填充数组字段 ia1d 为 NULL
SELECT ia1d FROM jsonb_populate_record(NULL::jsbrec, '{"ia1d": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充数组字段 ia1d 为整数
SELECT ia1d FROM jsonb_populate_record(NULL::jsbrec, '{"ia1d": 123}') q;
-- 预期结果：失败，因为字段 ia1d 是数组类型，不能直接赋值为整数
-- Step3：验证填充数组字段 ia1d 为一维数组
SELECT ia1d FROM jsonb_populate_record(NULL::jsbrec, '{"ia1d": [1, "2", null, 4]}') q;
-- 预期结果：失败，check constraint "jsb_int_array_1d_check"
-- Step4：验证填充数组字段 ia1d 为一维数组，长度为 3
SELECT ia1d FROM jsonb_populate_record(NULL::jsbrec, '{"ia1d": [1, "2", null]}') q;
-- 预期结果：返回数组 [1, 2, null]，字段 ia1d 被正确填充

