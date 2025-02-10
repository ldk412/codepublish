-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例125：验证jsonb_set函数的设置操作（字符串值）
-- 用例描述：验证jsonb_set函数是否正确设置指定路径的字符串值
-- Step1：设置数组 'b' 的最后一个元素为字符串 "test"
select jsonb_set('{"n":null, "a":1, "b":[1,2], "c":{"1":2}, "d":{"1":[2,3]}}'::jsonb, '{b,-1}', '"test"');
-- 预期结果：返回{"n":null, "a":1, "b":[1,"test"], "c":{"1":2}, "d":{"1":[2,3]}}
-- Step2：设置数组 'b' 的最后一个元素为对象 {"f": "test"}
select jsonb_set('{"n":null, "a":1, "b":[1,2], "c":{"1":2}, "d":{"1":[2,3]}}'::jsonb, '{b,-1}', '{"f": "test"}');
-- 预期结果：返回{"n":null, "a":1, "b":[1,{"f":"test"}], "c":{"1":2}, "d":{"1":[2,3]}}

