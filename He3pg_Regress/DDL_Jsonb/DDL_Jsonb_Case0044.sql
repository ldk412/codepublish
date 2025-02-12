-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例44：验证 jsonb_object 函数对奇数个元素的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理奇数个元素
-- Step1：验证奇数个元素
SELECT jsonb_object('{a,b,c}');
-- 预期结果：抛出错误，数组元素数量必须为偶数

