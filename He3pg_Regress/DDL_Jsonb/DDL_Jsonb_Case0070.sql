-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例70：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的数组字段 ia1 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jsbrec 的数组字段 ia1
-- Step1：验证填充数组字段 ia1 为 NULL
SELECT ia1 FROM jsonb_populate_record(NULL::jsbrec, '{"ia1": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充数组字段 ia1 为整数
SELECT ia1 FROM jsonb_populate_record(NULL::jsbrec, '{"ia1": 123}') q;
-- 预期结果：返回 NULL，因为字段 ia1 是数组类型，不能直接赋值为整数
-- Step3：验证填充数组字段 ia1 为一维数组
SELECT ia1 FROM jsonb_populate_record(NULL::jsbrec, '{"ia1": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, 2, null, 4]，字段 ia1 被正确填充
-- Step4：验证填充数组字段 ia1 为二维数组
SELECT ia1 FROM jsonb_populate_record(NULL::jsbrec, '{"ia1": [[1, 2, 3]]}') q;
-- 预期结果：返回二维数组 [[1, 2, 3]]，字段 ia1 被正确填充

