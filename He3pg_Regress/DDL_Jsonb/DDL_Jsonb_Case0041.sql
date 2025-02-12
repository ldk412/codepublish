-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例41：验证 jsonb_object 函数对空对象的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理空对象
-- Step1：验证一维空对象
SELECT jsonb_object('{}');
-- 预期结果：返回一个空的 JSONB 对象 {}
-- Step2：验证二维空对象
SELECT jsonb_object('{}', '{}');
-- 预期结果：返回一个空的 JSONB 对象 {}

