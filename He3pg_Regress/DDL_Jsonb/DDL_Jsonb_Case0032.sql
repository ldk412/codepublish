-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例32：验证jsonb_build_array函数
-- 用例描述：验证jsonb_build_array函数，用于构建JSONB数组
-- Step1：验证构建包含多种类型元素的数组
SELECT jsonb_build_array('a', 1, 'b', 1.2, 'c', true, 'd', null, 'e', json '{"x": 3, "y": [1,2,3]}'); 
-- 预期结果：返回一个包含字符串、整数、浮点数、布尔值、null和JSON对象的JSONB数组
-- Step2：验证构建包含NULL的数组
SELECT jsonb_build_array('a', NULL);
-- 预期结果：返回一个包含字符串和NULL的JSONB数组
-- Step3：验证构建空数组
SELECT jsonb_build_array(VARIADIC NULL::text[]);
-- 预期结果：返回一个空的JSONB数组
-- Step4：验证构建空数组（使用空文本数组）
SELECT jsonb_build_array(VARIADIC '{}'::text[]);
-- 预期结果：返回一个空的JSONB数组
-- Step5：验证构建包含字符串的数组
SELECT jsonb_build_array(VARIADIC '{a,b,c}'::text[]);
-- 预期结果：返回一个包含字符串的JSONB数组
-- Step6：验证构建包含字符串和NULL的数组
SELECT jsonb_build_array(VARIADIC ARRAY['a', NULL]::text[]);
-- 预期结果：返回一个包含字符串和NULL的JSONB数组
-- Step7：验证构建包含字符串的数组（使用文本数组）
SELECT jsonb_build_array(VARIADIC '{1,2,3,4}'::text[]);
-- 预期结果：返回一个包含字符串的JSONB数组
-- Step8：验证构建包含整数的数组
SELECT jsonb_build_array(VARIADIC '{1,2,3,4}'::int[]);
-- 预期结果：返回一个包含整数的JSONB数组
-- Step9：验证构建包含二维数组的数组
SELECT jsonb_build_array(VARIADIC '{{1,4},{2,5},{3,6}}'::int[][]);
-- 预期结果：返回一个包含二维数组的JSONB数组

