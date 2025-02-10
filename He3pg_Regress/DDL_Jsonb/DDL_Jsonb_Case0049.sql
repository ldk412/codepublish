-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例49：验证 jsonb_object 函数对多维数组的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理多维数组
-- Step1：验证多维数组
SELECT jsonb_object('{{a,1},{b,2},{3,NULL},{"d e f","a b c"}}', '{{a,1},{b,2},{3,NULL},{"d e f","a b c"}}');
-- 预期结果：抛出错误，数组维度必须为一维或二维

