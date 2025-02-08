-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例1：验证macaddr8类型的有效输入
-- 用例描述：验证macaddr8类型在不同格式下的有效输入，测试是否能正确解析和存储
-- Step1：验证标准格式的macaddr8输入
SELECT '08:00:2b:01:02:03     '::macaddr8;
-- Step2：验证带有前后空格的macaddr8输入
SELECT '    08:00:2b:01:02:03     '::macaddr8;
-- Step3：验证无后空格的macaddr8输入
SELECT '    08:00:2b:01:02:03'::macaddr8;
-- Step4：验证8组十六进制数的标准格式输入
SELECT '08:00:2b:01:02:03:04:05     '::macaddr8;
-- Step5：验证带有前后空格的8组十六进制数输入
SELECT '    08:00:2b:01:02:03:04:05     '::macaddr8;
-- Step6：验证无后空格的8组十六进制数输入
SELECT '    08:00:2b:01:02:03:04:05'::macaddr8;
-- 预期结果：所有查询均成功执行，返回相应的macaddr8值

