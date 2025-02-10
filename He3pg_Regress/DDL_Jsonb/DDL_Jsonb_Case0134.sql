-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例134：验证tsvector函数对jsonb类型的空值或特殊值的处理
-- 用例描述：验证tsvector函数对jsonb类型的空字符串、空对象、空数组和null值的处理是否正确
-- Step1：验证空字符串
SELECT to_tsvector('""'::jsonb);
-- 预期结果：返回空的tsvector
-- Step2：验证空对象
SELECT to_tsvector('{}'::jsonb);
-- 预期结果：返回空的tsvector
-- Step3：验证空数组
SELECT to_tsvector('[]'::jsonb);
-- 预期结果：返回空的tsvector
-- Step4：验证null值
SELECT to_tsvector('null'::jsonb);
-- 预期结果：返回空的tsvector

