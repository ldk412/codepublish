-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例24：验证JSONB的exists函数
-- 用例描述：验证JSONB的exists函数，检查键是否存在
-- Step1：验证键存在
SELECT jsonb_exists('{"a":null, "b":"qq"}', 'a'); -- 预期结果：返回 `True`，表示键 'a' 存在
-- Step2：验证键存在
SELECT jsonb_exists('{"a":null, "b":"qq"}', 'b'); -- 预期结果：返回 `True`，表示键 'b' 存在
-- Step3：验证键不存在
SELECT jsonb_exists('{"a":null, "b":"qq"}', 'c'); -- 预期结果：返回 `False`，表示键 'c' 不存在
-- Step4：验证键存在（值为字符串 "null"）
SELECT jsonb_exists('{"a":"null", "b":"qq"}', 'a'); -- 预期结果：返回 `True`，表示键 'a' 存在

