-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例48：验证 jsonb_object 函数的两参数形式
-- 用例描述：验证 jsonb_object 函数是否可以正确处理两参数形式
-- Step1：验证两参数形式
select jsonb_object('{a,b,c,"d e f"}','{1,2,3,"a b c"}');
-- 预期结果：返回一个 JSONB 对象，包含键值对

