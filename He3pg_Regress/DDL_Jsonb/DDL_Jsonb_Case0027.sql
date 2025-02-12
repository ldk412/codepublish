-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例27：验证JSONB的exists_any函数
-- 用例描述：验证JSONB的exists_any函数，检查多个键中是否至少有一个存在
-- Step1：验证至少一个键存在
SELECT jsonb_exists_any('{"a":null, "b":"qq"}', ARRAY['a','b']); -- 预期结果：返回 `True`，表示至少一个键存在
-- Step2：验证至少一个键存在（顺序不同）
SELECT jsonb_exists_any('{"a":null, "b":"qq"}', ARRAY['b','a']); -- 预期结果：返回 `True`，表示至少一个键存在
-- Step3：验证至少一个键存在（部分存在）
SELECT jsonb_exists_any('{"a":null, "b":"qq"}', ARRAY['c','a']); -- 预期结果：返回 `True`，表示至少一个键存在
-- Step4：验证所有键都不存在
SELECT jsonb_exists_any('{"a":null, "b":"qq"}', ARRAY['c','d']); -- 预期结果：返回 `False`，表示所有键都不存在
-- Step5：验证空数组
SELECT jsonb_exists_any('{"a":null, "b":"qq"}', '{}'::text[]); -- 预期结果：返回 `False`，表示空数组中没有键存在

