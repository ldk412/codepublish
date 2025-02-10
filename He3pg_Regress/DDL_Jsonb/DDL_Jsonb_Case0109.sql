-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例109：验证jsonb_strip_nulls函数的行为
-- 用例描述：验证jsonb_strip_nulls函数是否正确移除jsonb对象中的null值
-- Step1：验证空对象是否被正确处理
select jsonb_strip_nulls('{"a": {"b": null, "c": null}, "d": {} }');
-- 预期结果：返回{"d": {}}

