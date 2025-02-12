-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例43：验证 jsonb_object 函数对二维数组的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理二维数组
-- Step1：验证二维数组
SELECT jsonb_object('{{a,1},{b,2},{3,NULL},{"d e f","a b c"}}');
-- 预期结果：返回一个 JSONB 对象，包含键值对

