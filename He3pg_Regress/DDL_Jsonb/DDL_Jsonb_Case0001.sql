-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例1：验证JSONB字符串的合法性
-- 用例描述：验证JSONB字符串的合法性，包括正确和错误的字符串格式
-- Step1：验证空字符串
SELECT '""'::jsonb; -- OK，空字符串是合法的JSONB字符串
-- Step2：验证单引号字符串
SELECT $$''$$::jsonb; -- ERROR，单引号字符串不合法，JSONB要求双引号
-- Step3：验证正确的字符串
SELECT '"abc"'::jsonb; -- OK，双引号字符串是合法的
-- Step4：验证未闭合的字符串
SELECT '"abc'::jsonb; -- ERROR，字符串未闭合
-- Step5：验证包含未转义换行符的字符串
SELECT '"abc
def"'::jsonb; -- ERROR，未转义的换行符不合法
-- Step6：验证包含合法转义字符的字符串
SELECT '"\n\"\\"'::jsonb; -- OK，包含合法转义字符的字符串
-- Step7：验证包含非法转义字符的字符串
SELECT '"\v"'::jsonb; -- ERROR，非法转义字符

