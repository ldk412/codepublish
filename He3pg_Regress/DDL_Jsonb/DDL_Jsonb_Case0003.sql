-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例3：验证JSONB数组的合法性
-- 用例描述：验证JSONB数组的合法性，包括正确和错误的数组格式
-- Step1：验证空数组
SELECT '[]'::jsonb; -- OK，空数组是合法的
-- Step2：验证嵌套数组
SELECT '[[[[[[[[[[[[[[[[[[]]]]]]]]'::jsonb; -- OK，嵌套数组是合法的
-- Step3：验证包含元素的数组
SELECT '[1,2]'::jsonb; -- OK，包含元素的数组是合法的
-- Step4：验证带有尾随逗号的数组
SELECT '[1,2,]'::jsonb; -- ERROR，尾随逗号不合法
-- Step5：验证未闭合的数组
SELECT '[1,2'::jsonb; -- ERROR，数组未闭合
-- Step6：验证嵌套未闭合的数组
SELECT '[1,[2]'::jsonb; -- ERROR，嵌套数组未闭合

