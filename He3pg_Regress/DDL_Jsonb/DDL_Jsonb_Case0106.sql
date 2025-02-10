-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例106：验证jsonb嵌套路径提取
-- 用例描述：验证jsonb嵌套路径的提取行为
-- Step1：提取对象路径
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{0}';
-- 预期结果：返回null
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{a}';
-- 预期结果：返回"b"
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c}';
-- 预期结果：返回数组[1,2,3]
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,0}';
-- 预期结果：返回1
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,1}';
-- 预期结果：返回2
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,2}';
-- 预期结果：返回3
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,3}';
-- 预期结果：返回null
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,-1}';
-- 预期结果：返回3
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,-3}';
-- 预期结果：返回1
SELECT '{"a":"b","c":[1,2,3]}'::jsonb #> '{c,-4}';
-- 预期结果：返回null
-- Step2：提取数组路径
SELECT '[0,1,2,[3,4],{"5":"five"}]'::jsonb #> '{0}';
-- 预期结果：返回0
SELECT '[0,1,2,[3,4],{"5":"five"}]'::jsonb #> '{3}';
-- 预期结果：返回数组[3,4]
SELECT '[0,1,2,[3,4],{"5":"five"}]'::jsonb #> '{4}';
-- 预期结果：返回对象{"5":"five"}
SELECT '[0,1,2,[3,4],{"5":"five"}]'::jsonb #> '{4,5}';
-- 预期结果：返回"five"

