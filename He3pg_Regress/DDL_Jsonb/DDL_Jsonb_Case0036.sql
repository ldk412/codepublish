-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例36：验证 jsonb_build_object 函数对键的限制
-- 用例描述：验证 jsonb_build_object 函数是否正确处理键的限制，包括键不能为 NULL 和必须为标量
-- Step1：验证键为 NULL
SELECT jsonb_build_object(null,2);
-- 预期结果：抛出错误，键不能为 NULL
-- Step2：验证键为非标量类型
SELECT jsonb_build_object(r,2) FROM (SELECT 1 AS a, 2 AS b) r;
-- 预期结果：抛出错误，键必须为标量

