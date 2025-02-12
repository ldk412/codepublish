-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例6：验证JSONB的其他类型
-- 用例描述：验证JSONB的布尔值、null值和空值
-- Step1：验证布尔值
SELECT 'true'::jsonb; -- OK，布尔值true是合法的
SELECT 'false'::jsonb; -- OK，布尔值false是合法的
-- Step2：验证null值
SELECT 'null'::jsonb; -- OK，null值是合法的
-- Step3：验证带有额外空格的布尔值
SELECT ' true '::jsonb; -- OK，即使有额外空格，布尔值也是合法的
-- Step4：验证多个值
SELECT 'true false'::jsonb; -- ERROR，多个值不合法
SELECT 'true, false'::jsonb; -- ERROR，多个值不合法
-- Step5：验证非法关键字
SELECT 'truf'::jsonb; -- ERROR，非法关键字
SELECT 'trues'::jsonb; -- ERROR，非法关键字
-- Step6：验证空值
SELECT ''::jsonb; -- ERROR，空值不合法
SELECT '    '::jsonb; -- ERROR，空值不合法

