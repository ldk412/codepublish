-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例51：验证 jsonb_object 函数对 NULL 键的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理 NULL 键
-- Step1：验证 NULL 键
select jsonb_object('{a,b,NULL,"d e f"}','{1,2,3,"a b c"}');
-- 预期结果：抛出错误，键不能为 NULL

