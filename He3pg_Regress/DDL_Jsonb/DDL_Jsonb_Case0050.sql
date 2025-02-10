-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例50：验证 jsonb_object 函数对不匹配维度的处理
-- 用例描述：验证 jsonb_object 函数是否可以正确处理不匹配维度
-- Step1：验证不匹配维度
select jsonb_object('{a,b,c,"d e f",g}','{1,2,3,"a b c"}');
-- 预期结果：抛出错误，键值对数量不匹配
-- Step2：验证不匹配维度
select jsonb_object('{a,b,c,"d e f"}','{1,2,3,"a b c",g}');
-- 预期结果：抛出错误，键值对数量不匹配

