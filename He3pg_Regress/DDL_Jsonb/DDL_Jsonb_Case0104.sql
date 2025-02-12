-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例104：验证jsonb的嵌套包含关系
-- Step1: 测试jsonb对象的嵌套包含关系
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回True
SELECT '{"a":[2,1],"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回True
SELECT '{"a":{"1":2},"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回False
SELECT '{"a":{"2":1},"c":"b"}'::jsonb @> '{"a":[1,2]}';
-- 预期结果：返回False
SELECT '{"a":{"1":2},"c":"b"}'::jsonb @> '{"a":{"1":2}}';
-- 预期结果：返回True
SELECT '{"a":{"2":1},"c":"b"}'::jsonb @> '{"a":{"1":2}}';
-- 预期结果：返回False
SELECT '["a","b"]'::jsonb @> '["a","b","c","b"]';
-- 预期结果：返回False
SELECT '["a","b","c","b"]'::jsonb @> '["a","b"]';
-- 预期结果：返回True
SELECT '["a","b","c",[1,2]]'::jsonb @> '["a",[1,2]]';
-- 预期结果：返回True
SELECT '["a","b","c",[1,2]]'::jsonb @> '["b",[1,2]]';
-- 预期结果：返回True
-- Step2: 测试jsonb数组的嵌套包含关系
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[1]}';
-- 预期结果：返回True
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[2]}';
-- 预期结果：返回True
SELECT '{"a":[1,2],"c":"b"}'::jsonb @> '{"a":[3]}';
-- 预期结果：返回False
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"c":3}]}';
-- 预期结果：返回True
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"x":4}]}';
-- 预期结果：返回True
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"x":4},3]}';
-- 预期结果：返回True
SELECT '{"a":[1,2,{"c":3,"x":4}],"c":"b"}'::jsonb @> '{"a":[{"x":4},1]}';
-- 预期结果：返回True

