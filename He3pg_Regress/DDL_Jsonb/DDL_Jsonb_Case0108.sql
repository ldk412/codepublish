-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例108：验证jsonb_strip_nulls函数
-- 用例描述：验证jsonb_strip_nulls函数的行为
-- Step1：测试jsonb_strip_nulls函数
select jsonb_strip_nulls(null);
-- 预期结果：返回null
select jsonb_strip_nulls('1');
-- 预期结果：返回1
select jsonb_strip_nulls('"a string"');
-- 预期结果：返回"a string"
select jsonb_strip_nulls('null');
-- 预期结果：返回null
select jsonb_strip_nulls('[1,2,null,3,4]');
-- 预期结果：返回[1,2,3,4]
select jsonb_strip_nulls('{"a":1,"b":null,"c":[2,null,3],"d":{"e":4,"f":null}}');
-- 预期结果：返回{"a":1,"c":[2,3],"d":{"e":4}}
select jsonb_strip_nulls('[1,{"a":1,"b":null,"c":2},3]');
-- 预期结果：返回[1,{"a":1,"c":2},3]

