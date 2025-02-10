-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例120：验证jsonb对象的减法操作
-- 用例描述：验证jsonb对象的减法操作是否正确处理键的删除
-- Step1：删除键 'a'
select '{"a":1 , "b":2, "c":3}'::jsonb - 'a';
-- 预期结果：返回{"b":2, "c":3}
-- Step2：删除键 'a'，值为null
select '{"a":null , "b":2, "c":3}'::jsonb - 'a';
-- 预期结果：返回{"b":2, "c":3}
-- Step3：删除键 'b'
select '{"a":1 , "b":2, "c":3}'::jsonb - 'b';
-- 预期结果：返回{"a":1, "c":3}
-- Step4：删除键 'c'
select '{"a":1 , "b":2, "c":3}'::jsonb - 'c';
-- 预期结果：返回{"a":1, "b":2}
-- Step5：尝试删除不存在的键 'd'
select '{"a":1 , "b":2, "c":3}'::jsonb - 'd';
-- 预期结果：返回原始对象{"a":1, "b":2, "c":3}
-- Step6：验证删除键后对象的存储大小
select pg_column_size('{"a":1 , "b":2, "c":3}'::jsonb - 'b') = pg_column_size('{"a":1, "c":3}'::jsonb);
-- 预期结果：返回True

