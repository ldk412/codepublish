-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例122：验证jsonb数组的减法操作
-- 用例描述：验证jsonb数组的减法操作是否正确处理数组元素的删除
-- Step1：删除数组索引 3（超出范围）
select '["a","b","c"]'::jsonb - 3;
-- 预期结果：返回["a","b","c"]
-- Step2：删除数组索引 2
select '["a","b","c"]'::jsonb - 2;
-- 预期结果：返回["a","b"]
-- Step3：删除数组索引 1
select '["a","b","c"]'::jsonb - 1;
-- 预期结果：返回["a","c"]
-- Step4：删除数组索引 0
select '["a","b","c"]'::jsonb - 0;
-- 预期结果：返回["b","c"]
-- Step5：删除数组索引 -1（最后一个元素）
select '["a","b","c"]'::jsonb - -1;
-- 预期结果：返回["a","b"]
-- Step6：删除数组索引 -2
select '["a","b","c"]'::jsonb - -2;
-- 预期结果：返回["a","c"]
-- Step7：删除数组索引 -3
select '["a","b","c"]'::jsonb - -3;
-- 预期结果：返回["b","c"]
-- Step8：删除数组索引 -4（超出范围）
select '["a","b","c"]'::jsonb - -4;
-- 预期结果：返回["a","b","c"]

