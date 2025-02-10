-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例52：验证 jsonb_object 函数对空键的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理空键
-- Step1：验证空键
select jsonb_object('{a,b,"","d e f"}','{1,2,3,"a b c"}');
-- 预期结果：返回一个 JSONB 对象，包含空键

