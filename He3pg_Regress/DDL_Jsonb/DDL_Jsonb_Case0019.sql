-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例19：验证JSONB的包含关系
-- 用例描述：验证JSONB的包含关系，包括数组和标量的包含关系
-- Step1：验证数组包含数组
SELECT '[5]'::jsonb @> '[5]'; -- 预期结果：返回 `True`，表示数组包含数组
-- Step2：验证标量包含标量
SELECT '5'::jsonb @> '5'; -- 预期结果：返回 `True`，表示标量包含标量
-- Step3：验证数组包含标量
SELECT '[5]'::jsonb @> '5'; -- 预期结果：返回 `True`，表示数组包含标量
-- Step4：验证标量不包含数组
SELECT '5'::jsonb @> '[5]'; -- 预期结果：返回 `False`，表示标量不包含数组

