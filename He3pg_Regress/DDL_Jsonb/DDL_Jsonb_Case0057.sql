-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例57：验证 jsonb 提取路径操作符 (#>) 对于嵌套对象和数组
-- 用例描述：验证 jsonb 提取路径操作符 (#>) 是否可以正确提取嵌套对象和数组中的值
-- Step1：验证提取嵌套对象中的值
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a'];
-- 预期结果：返回 {"b":{"c": "foo"}}
-- Step2：验证提取嵌套对象中的值，路径中包含 NULL
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a', null];
-- 预期结果：返回 NULL
-- Step3：验证提取嵌套对象中的值，路径中包含空字符串
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a', ''];
-- 预期结果：返回 NULL，因为空字符串被视为无效路径
-- Step4：验证提取嵌套对象中的值，路径中包含有效键
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a','b'];
-- 预期结果：返回 {"c": "foo"}，表示成功提取路径 'a.b' 的值
-- Step5：验证提取嵌套对象中的值，完整路径
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a','b','c'];
-- 预期结果：返回 "foo"
-- Step6：验证提取嵌套对象中的值，路径超出范围
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a','b','c','d'];
-- 预期结果：返回 NULL
-- Step7：验证提取嵌套对象中的值，路径中包含不存在的键
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #> array['a','z','c'];
-- 预期结果：返回 NULL

