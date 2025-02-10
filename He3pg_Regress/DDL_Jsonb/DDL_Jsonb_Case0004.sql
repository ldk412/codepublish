-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例4：验证JSONB对象的合法性
-- 用例描述：验证JSONB对象的合法性，包括正确和错误的对象格式
-- Step1：验证空对象
SELECT '{}'::jsonb; -- OK，空对象是合法的
-- Step2：验证缺少值的对象
SELECT '{"abc"}'::jsonb; -- ERROR，缺少值
-- Step3：验证正确的对象
SELECT '{"abc":1}'::jsonb; -- OK，键值对是合法的
-- Step4：验证键不是字符串的对象
SELECT '{1:"abc"}'::jsonb; -- ERROR，键必须是字符串
-- Step5：验证使用错误分隔符的对象
SELECT '{"abc",1}'::jsonb; -- ERROR，错误的分隔符
SELECT '{"abc"=1}'::jsonb; -- ERROR，错误的分隔符
SELECT '{"abc"::1}'::jsonb; -- ERROR，错误的分隔符
-- Step6：验证复杂的嵌套对象
SELECT '{"abc":1,"def":2,"ghi":[3,4],"hij":{"klm":5,"nop":[6]}}'::jsonb; -- OK，复杂的嵌套对象是合法的
-- Step7：验证包含错误冒号位置的对象
SELECT '{"abc":1:2}'::jsonb; -- ERROR，错误的冒号位置
-- Step8：验证缺少值的对象
SELECT '{"abc":1,3}'::jsonb; -- ERROR，缺少值

