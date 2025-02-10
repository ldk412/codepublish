-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例46：验证 jsonb_object 函数对多列数组的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理多列数组
-- Step1：验证多列数组
SELECT jsonb_object('{{a,b,c},{b,c,d}}');
-- 预期结果：抛出错误，数组元素数量必须为偶数

