-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例72：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的数组字段 ia2 的处理
-- 用例描述：验证 jsonb_populate_record 函数是否可以正确填充自定义类型 jsbrec 的数组字段 ia2
-- Step1：验证填充数组字段 ia2 为一维数组
SELECT ia2 FROM jsonb_populate_record(NULL::jsbrec, '{"ia2": [1, "2", null, 4]}') q;
-- 预期结果：返回数组 [1, 2, null, 4]，字段 ia2 被正确填充
-- Step2：验证填充数组字段 ia2 为二维数组
SELECT ia2 FROM jsonb_populate_record(NULL::jsbrec, '{"ia2": [[1, 2], [null, 4]]}') q;
-- 预期结果：返回二维数组 [[1, 2], [null, 4]]，字段 ia2 被正确填充
-- Step3：验证填充数组字段 ia2 为二维空数组
SELECT ia2 FROM jsonb_populate_record(NULL::jsbrec, '{"ia2": [[], []]}') q;
-- 预期结果：返回二维空数组 [[], []]，字段 ia2 被正确填充
-- Step4：验证填充数组字段 ia2 为不规则二维数组
SELECT ia2 FROM jsonb_populate_record(NULL::jsbrec, '{"ia2": [[1, 2], [3]]}') q;
-- 预期结果：失败，Multidimensional arrays must have sub-arrays with matching dimensions.
-- Step5：验证填充数组字段 ia2 为不规则二维数组
SELECT ia2 FROM jsonb_populate_record(NULL::jsbrec, '{"ia2": [[1, 2], 3, 4]}') q;
-- 预期结果：失败，expected JSON array

