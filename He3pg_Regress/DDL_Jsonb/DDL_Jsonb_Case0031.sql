-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例31：验证JSONB的typeof函数
-- 用例描述：验证JSONB的typeof函数，检查JSONB值的类型
-- Step1：验证空对象的类型
SELECT jsonb_typeof('{}') AS object; -- 预期结果：返回 `object`
-- Step2：验证包含键值对的对象的类型
SELECT jsonb_typeof('{"c":3,"p":"o"}') AS object; -- 预期结果：返回 `object`
-- Step3：验证空数组的类型
SELECT jsonb_typeof('[]') AS array; -- 预期结果：返回 `array`
-- Step4：验证包含元素的数组的类型
SELECT jsonb_typeof('["a", 1]') AS array; -- 预期结果：返回 `array`
-- Step5：验证null值的类型
SELECT jsonb_typeof('null') AS "null"; -- 预期结果：返回 `null`
-- Step6：验证整数的类型
SELECT jsonb_typeof('1') AS number; -- 预期结果：返回 `number`
-- Step7：验证负整数的类型
SELECT jsonb_typeof('-1') AS number; -- 预期结果：返回 `number`
-- Step8：验证浮点数的类型
SELECT jsonb_typeof('1.0') AS number; -- 预期结果：返回 `number`
-- Step9：验证科学计数法的类型
SELECT jsonb_typeof('1e2') AS number; -- 预期结果：返回 `number`
-- Step10：验证负浮点数的类型
SELECT jsonb_typeof('-1.0') AS number; -- 预期结果：返回 `number`
-- Step11：验证布尔值true的类型
SELECT jsonb_typeof('true') AS boolean; -- 预期结果：返回 `boolean`
-- Step12：验证布尔值false的类型
SELECT jsonb_typeof('false') AS boolean; -- 预期结果：返回 `boolean`
-- Step13：验证字符串类型的值
SELECT jsonb_typeof('"hello"') AS string; -- 预期结果：返回 `string`
-- Step14：验证布尔值字符串的类型
SELECT jsonb_typeof('"true"') AS string; -- 预期结果：返回 `string`
-- Step15：验证数字字符串的类型
SELECT jsonb_typeof('"1.0"') AS string; -- 预期结果：返回 `string`

