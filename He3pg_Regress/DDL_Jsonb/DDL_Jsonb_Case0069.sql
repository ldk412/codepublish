-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例69：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的数组字段 ia 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jsbrec 的数组字段 ia
-- Step1：验证填充数组字段 ia 为 NULL
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": null}') q;
-- 预期结果：返回 NULL，因为 JSONB 中的值为 null
-- Step2：验证填充数组字段 ia 为整数
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": 123}') q;
-- 预期结果：返回 NULL，因为字段 ia 是数组类型，不能直接赋值为整数
-- Step3：验证填充数组字段 ia 为一维数组
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, 2, null, 4]，字段 ia 被正确填充
-- Step4：验证填充数组字段 ia 为二维数组
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": [[1, 2], [3, 4]]}') q;
-- 预期结果：返回二维数组 [[1, 2], [3, 4]]，字段 ia 被正确填充
-- Step5：验证填充数组字段 ia 为不规则二维数组
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": [[1], 2]}') q;
-- 预期结果：返回数组 [[1], 2]，字段 ia 被正确填充，但数组结构不规则
-- Step6：验证填充数组字段 ia 为不规则二维数组
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": [[1], [2, 3]]}') q;
-- 预期结果：返回二维数组 [[1], [2, 3]]，字段 ia 被正确填充，但数组结构不规则
-- Step7：验证填充数组字段 ia 为字符串表示的数组
SELECT ia FROM jsonb_populate_record(NULL::jsbrec, '{"ia": "{1,2,3}"}') q;
-- 预期结果：返回数组 [1, 2, 3]，字段 ia 被正确填充，字符串表示的数组被解析为实际数组

