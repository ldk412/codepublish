-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例123：验证jsonb对象的批量删除操作
-- 用例描述：验证jsonb对象的批量删除操作是否正确处理多个键的删除
-- Step1：删除单个键 'b'
select '{"a":1 , "b":2, "c":3}'::jsonb - '{b}'::text[];
-- 预期结果：返回{"a":1, "c":3}
-- Step2：删除多个键 'c' 和 'b'
select '{"a":1 , "b":2, "c":3}'::jsonb - '{c,b}'::text[];
-- 预期结果：返回{"a":1}
-- Step3：尝试删除空键集
select '{"a":1 , "b":2, "c":3}'::jsonb - '{}'::text[];
-- 预期结果：返回原始对象{"a":1, "b":2, "c":3}

