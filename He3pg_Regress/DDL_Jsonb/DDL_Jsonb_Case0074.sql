-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例74：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的数组字段 ia3 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jsbrec 的数组字段 ia3
-- Step1：验证填充数组字段 ia3 为一维数组
SELECT ia3 FROM jsonb_populate_record(NULL::jsbrec, '{"ia3": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, 2, null, 4]，字段 ia3 被正确填充
-- Step2：验证填充数组字段 ia3 为二维数组
SELECT ia3 FROM jsonb_populate_record(NULL::jsbrec, '{"ia3": [[1, 2], [null, 4]]}') q;
-- 预期结果：返回二维数组 [[1, 2], [null, 4]]，字段 ia3 被正确填充
-- Step3：验证填充数组字段 ia3 为三维数组
SELECT ia3 FROM jsonb_populate_record(NULL::jsbrec, '{"ia3": [ [[], []], [[], []], [[], []] ]}') q;
-- 预期结果：返回三维数组 [ [[], []], [[], []], [[], []] ]，字段 ia3 被正确填充
-- Step4：验证填充数组字段 ia3 为不规则三维数组
SELECT ia3 FROM jsonb_populate_record(NULL::jsbrec, '{"ia3": [ [[1, 2]], [[3, 4]] ]}') q;
-- 预期结果：返回三维数组 [ [[1, 2]], [[3, 4]] ]，字段 ia3 被正确填充
-- Step5：验证填充数组字段 ia3 为不规则三维数组
SELECT ia3 FROM jsonb_populate_record(NULL::jsbrec, '{"ia3": [ [[1, 2], [3, 4]], [[5, 6], [7, 8]] ]}') q;
-- 预期结果：返回三维数组 [ [[1, 2], [3, 4]], [[5, 6], [7, 8]] ]，字段 ia3 被正确填充
-- Step6：验证填充数组字段 ia3 为不规则三维数组
SELECT ia3 FROM jsonb_populate_record(NULL::jsbrec, '{"ia3": [ [[1, 2], [3, 4]], [[5, 6], [7, 8], [9, 10]] ]}') q;
-- 预期结果：失败，Multidimensional arrays must have sub-arrays with matching dimensions.

