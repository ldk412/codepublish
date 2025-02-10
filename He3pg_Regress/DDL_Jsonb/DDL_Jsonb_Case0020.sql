-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例20：验证JSONB的自包含关系
-- 用例描述：验证JSONB对象或数组是否包含自身
-- Step1：验证数组的自包含
SELECT '["9", ["7", "3"], 1]'::jsonb @> '["9", ["7", "3"], 1]'::jsonb; -- 预期结果：返回 `True`，表示数组包含自身
-- Step2：验证嵌套数组的自包含
SELECT '["9", ["7", "3"], ["1"]]'::jsonb @> '["9", ["7", "3"], ["1"]]'::jsonb; -- 预期结果：返回 `True`，表示嵌套数组包含自身
-- Step3：验证对象的包含关系（不匹配的情况）
SELECT '{ "name": "Bob", "tags": [ "enim", "qui"]}'::jsonb @> '{"tags":["qu"]}'; -- 预期结果：返回 `False`，表示对象不包含子对象

