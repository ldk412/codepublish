-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例62：验证 jsonb 提取路径操作符 (#>>) 对于数组中的文本值
-- 用例描述：验证 jsonb 提取路径操作符 (#>>) 是否可以正确提取数组中的文本值
-- Step1：验证提取数组中的文本值
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::jsonb #>> array['a','1','b'];
-- 预期结果：返回 "cc"
-- Step2：验证提取数组中的文本值，路径中包含不存在的键
SELECT '{"a": [{"b": "c"}, {"b": "cc"}]}'::jsonb #>> array['a','z','b'];
-- 预期结果：返回 NULL
-- Step3：验证提取数组中的文本值，路径中包含不存在的索引
SELECT '[{"b": "c"}, {"b": "cc"}]'::jsonb #>> array['1','b'];
-- 预期结果：返回 "cc"
-- Step4：验证提取数组中的文本值，路径中包含不存在的索引
SELECT '[{"b": "c"}, {"b": "cc"}]'::jsonb #>> array['z','b'];
-- 预期结果：返回 NULL
-- Step5：验证提取数组中的文本值，路径中包含 NULL 值
SELECT '[{"b": "c"}, {"b": null}]'::jsonb #>> array['1','b'];
-- 预期结果：返回 NULL

