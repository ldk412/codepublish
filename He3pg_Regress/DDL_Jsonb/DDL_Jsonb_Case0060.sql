-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例60：验证 jsonb 提取路径操作符 (#>>) 的行为
-- 用例描述：验证 jsonb 提取路径操作符 (#>>) 是否可以正确提取 JSONB 数据中的路径文本值
-- Step1：验证提取路径操作符 (#>>) 对于简单对象
SELECT '{"a": {"b":{"c": "foo"}}}'::jsonb #>> '{}';
-- 预期结果：返回整个 JSONB 对象的文本表示
-- Step2：验证提取路径操作符 (#>>) 对于简单数组
SELECT '[1,2,3]'::jsonb #>> '{}';
-- 预期结果：返回整个 JSONB 数组的文本表示
-- Step3：验证提取路径操作符 (#>>) 对于字符串
SELECT '"foo"'::jsonb #>> '{}';
-- 预期结果：返回字符串 "foo"
-- Step4：验证提取路径操作符 (#>>) 对于数字
SELECT '42'::jsonb #>> '{}';
-- 预期结果：返回数字 42
-- Step5：验证提取路径操作符 (#>>) 对于 NULL
SELECT 'null'::jsonb #>> '{}';
-- 预期结果：返回 NULL

