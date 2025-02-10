-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例34：验证 jsonb_build_array 和 jsonb_build_object 函数对空对象和数组的处理
-- 用例描述：验证 jsonb_build_array 和 jsonb_build_object 函数是否可以正确处理空对象和数组
-- Step1：验证空数组
SELECT jsonb_build_array();
-- 预期结果：返回一个空的 JSONB 数组 []
-- Step2：验证空对象
SELECT jsonb_build_object();
-- 预期结果：返回一个空的 JSONB 对象 {}

