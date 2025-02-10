-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例30：验证JSONB的 ?& 操作符
-- 用例描述：验证JSONB的 ?& 操作符，检查多个键是否全部存在
-- Step1：验证所有键都存在
SELECT jsonb '{"a":null, "b":"qq"}' ?& ARRAY['a','b']; -- 预期结果：返回 `True`，表示所有键都存在
-- Step2：验证所有键都存在（顺序不同）
SELECT jsonb '{"a":null, "b":"qq"}' ?& ARRAY['b','a']; -- 预期结果：返回 `True`，表示所有键都存在
-- Step3：验证部分键存在
SELECT jsonb '{"a":null, "b":"qq"}' ?& ARRAY['c','a']; -- 预期结果：返回 `False`，表示并非所有键都存在
-- Step4：验证所有键都不存在
SELECT jsonb '{"a":null, "b":"qq"}' ?& ARRAY['c','d']; -- 预期结果：返回 `False`，表示所有键都不存在
-- Step5：验证重复键和多余键
SELECT jsonb '{"a":null, "b":"qq"}' ?& ARRAY['a','a', 'b', 'b', 'b']; -- 预期结果：返回 `True`，表示所有键都存在（重复键不影响结果）
-- Step6：验证空数组
SELECT jsonb '{"a":null, "b":"qq"}' ?& '{}'::text[]; -- 预期结果：返回 `True`，表示空数组中没有键需要检查

