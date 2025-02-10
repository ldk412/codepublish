-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例35：验证 jsonb_build_object 函数对键的处理
-- 用例描述：验证 jsonb_build_object 函数是否正确处理键，包括非字符串键和标量键
-- Step1：验证键为非字符串类型
SELECT jsonb_build_object(1,2);
-- 预期结果：返回一个 JSONB 对象，键为 "1"（自动转换为字符串），值为 2

