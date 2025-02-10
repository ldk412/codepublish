-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例47：验证 jsonb_object 函数对多维数组的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理多维数组
-- Step1：验证多维数组
SELECT jsonb_object('{{{a,b},{c,d}},{{b,c},{d,e}}}}');
-- 预期结果：抛出错误，数组维度必须为一维或二维

