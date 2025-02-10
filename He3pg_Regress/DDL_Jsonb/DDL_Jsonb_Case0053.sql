-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例53：验证 jsonb_extract_path 和 jsonb_extract_path_text 函数的基本使用
-- 用例描述：验证 jsonb_extract_path 和 jsonb_extract_path_text 函数是否可以正确提取 JSONB 数据中的路径
-- Step1：验证提取路径（对象）
SELECT jsonb_extract_path('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f4','f6');
-- 预期结果：返回路径 'f4.f6' 的值，即 "stringy"
-- Step2：验证提取路径（对象）
SELECT jsonb_extract_path('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f2');
-- 预期结果：返回路径 'f2' 的值，即 {"f3":1}
-- Step3：验证提取路径（数组）
SELECT jsonb_extract_path('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',0::text);
-- 预期结果：返回路径 'f2[0]' 的值，即 "f3"
-- Step4：验证提取路径（数组）
SELECT jsonb_extract_path('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',1::text);
-- 预期结果：返回路径 'f2[1]' 的值，即 1
-- Step5：验证提取路径文本（对象）
SELECT jsonb_extract_path_text('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f4','f6');
-- 预期结果：返回路径 'f4.f6' 的文本值，即 "stringy"
-- Step6：验证提取路径文本（对象）
SELECT jsonb_extract_path_text('{"f2":{"f3":1},"f4":{"f5":99,"f6":"stringy"}}','f2');
-- 预期结果：返回路径 'f2' 的文本值，即 {"f3":1}
-- Step7：验证提取路径文本（数组）
SELECT jsonb_extract_path_text('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',0::text);
-- 预期结果：返回路径 'f2[0]' 的文本值，即 "f3"
-- Step8：验证提取路径文本（数组）
SELECT jsonb_extract_path_text('{"f2":["f3",1],"f4":{"f5":99,"f6":"stringy"}}','f2',1::text);
-- 预期结果：返回路径 'f2[1]' 的文本值，即 1

