-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例45：验证 jsonb_object 函数对单列数组的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理单列数组
-- Step1：验证单列数组
SELECT jsonb_object('{{a},{b}}');
-- 预期结果：抛出错误，数组元素数量必须为偶数

