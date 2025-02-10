-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例61：验证 jsonb 提取路径操作符 (#>>) 对于嵌套对象和数组
-- 用例描述：验证 jsonb 提取路径操作符 (#>>) 是否可以正确提取嵌套对象和数组中的文本值
-- Step1：验证提取嵌套对象中的文本值
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> array['a'];
-- 预期结果：返回 {"b":{"c": "foo"}} 的文本表示
-- Step2：验证提取嵌套对象中的文本值，路径中包含 NULL
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> array['a', null];
-- 预期结果：返回 NULL
-- Step3：验证提取嵌套对象中的文本值，路径中包含空字符串
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> array['a', ''];
-- 预期结果：返回 NULL
-- Step4：验证提取嵌套对象中的文本值，完整路径
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> array['a','b','c'];
-- 预期结果：返回 "foo"
-- Step5：验证提取嵌套对象中的文本值，路径超出范围
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> array['a','b','c','d'];
-- 预期结果：返回 NULL
-- Step6：验证提取嵌套对象中的文本值，路径中包含不存在的键
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> array['a','z','c'];
-- 预期结果：返回 NULL

