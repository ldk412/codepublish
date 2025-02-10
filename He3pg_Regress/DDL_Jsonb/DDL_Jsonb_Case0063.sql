-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例63：验证 jsonb 提取路径操作符 (#>>) 对于基本类型（字符串、数字）的处理
-- 用例描述：验证 jsonb 提取路径操作符 (#>>) 是否可以正确处理基本类型（字符串、数字）的路径提取
-- Step1：验证提取字符串类型的 JSONB 数据，路径中包含不存在的键
SELECT '"foo"'::jsonb #>> array['z'];
-- 预期结果：返回 NULL，因为字符串类型不支持路径提取，且 'z' 是无效路径
-- Step2：验证提取数字类型的 JSONB 数据，路径中包含不存在的键
SELECT '42'::jsonb #>> array['f2'];
-- 预期结果：返回 NULL，因为数字类型不支持路径提取，且 'f2' 是无效路径
-- Step3：验证提取数字类型的 JSONB 数据，路径中包含索引 '0'
SELECT '42'::jsonb #>> array['0'];
-- 预期结果：返回 NULL，因为数字类型不支持路径提取，且 '0' 是无效路径

