-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例40：验证 jsonb_object_agg 函数的使用
-- 用例描述：验证 jsonb_object_agg 函数是否可以正确聚合 JSONB 对象
-- Step1：验证基本使用
SELECT jsonb_object_agg(name, type) FROM foo;
-- 预期结果：返回一个聚合后的 JSONB 对象，包含表 foo 中的 name 和 type 列
-- Step2：验证包含 NULL 值
INSERT INTO foo VALUES (999999, NULL, 'bar');
SELECT jsonb_object_agg(name, type) FROM foo;
-- 预期结果：返回一个聚合后的 JSONB 对象，包含表 foo 中的 name 和 type 列，即使某些值为 NULL

