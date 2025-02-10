-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例119：验证jsonb对象的删除操作
-- 用例描述：验证jsonb对象的删除操作是否正确处理键的删除
-- Step1：删除键 'a'，值为非null
select jsonb_delete('{"a":1 , "b":2, "c":3}'::jsonb, 'a');
-- 预期结果：返回{"b":2, "c":3}
-- Step2：删除键 'a'，值为null
select jsonb_delete('{"a":null , "b":2, "c":3}'::jsonb, 'a');
-- 预期结果：返回{"b":2, "c":3}
-- Step3：删除键 'b'
select jsonb_delete('{"a":1 , "b":2, "c":3}'::jsonb, 'b');
-- 预期结果：返回{"a":1, "c":3}
-- Step4：删除键 'c'
select jsonb_delete('{"a":1 , "b":2, "c":3}'::jsonb, 'c');
-- 预期结果：返回{"a":1, "b":2}
-- Step5：尝试删除不存在的键 'd'
select jsonb_delete('{"a":1 , "b":2, "c":3}'::jsonb, 'd');
-- 预期结果：返回原始对象{"a":1, "b":2, "c":3}

