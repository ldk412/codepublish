-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例54：验证 jsonb_extract_path 和 jsonb_extract_path_text 函数对 NULL 值的处理
-- 用例描述：验证 jsonb_extract_path 和 jsonb_extract_path_text 函数是否可以正确处理路径中的 NULL 值
-- Step1：验证路径中的 NULL 值（对象）
SELECT jsonb_extract_path('{"f2":{"f3":1},"f4":{"f5":null,"f6":"stringy"}}','f4','f5') IS NULL AS expect_false;
-- 预期结果：返回 false，表示路径 'f4.f5' 的值为 NULL
-- Step2：验证路径中的 NULL 值（对象）
SELECT jsonb_extract_path_text('{"f2":{"f3":1},"f4":{"f5":null,"f6":"stringy"}}','f4','f5') IS NULL AS expect_true;
-- 预期结果：返回 true，表示路径 'f4.f5' 的文本值为 NULL
-- Step3：验证路径中的 NULL 值（数组）
SELECT jsonb_extract_path('{"f2":{"f3":1},"f4":[0,1,2,null]}','f4','3') IS NULL AS expect_false;
-- 预期结果：返回 false，表示路径 'f4[3]' 的值为 NULL
-- Step4：验证路径中的 NULL 值（数组）
SELECT jsonb_extract_path_text('{"f2":{"f3":1},"f4":[0,1,2,null]}','f4','3') IS NULL AS expect_true;
-- 预期结果：返回 true，表示路径 'f4[3]' 的文本值为 NULL

