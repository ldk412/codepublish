-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例2：验证macaddr8类型的无效输入
-- 用例描述：验证macaddr8类型在不同格式下的无效输入，测试是否能正确拒绝
-- Step1：验证带有额外字符的macaddr8输入
SELECT '123    08:00:2b:01:02:03'::macaddr8; -- invalid
-- Step2：验证带有尾部额外字符的macaddr8输入
SELECT '08:00:2b:01:02:03  123'::macaddr8; -- invalid
-- Step3：验证带有额外字符的8组十六进制数输入
SELECT '123    08:00:2b:01:02:03:04:05'::macaddr8; -- invalid
-- Step4：验证带有尾部额外字符的8组十六进制数输入
SELECT '08:00:2b:01:02:03:04:05  123'::macaddr8; -- invalid
-- Step5：验证超过8组十六进制数的输入
SELECT '08:00:2b:01:02:03:04:05:06:07'::macaddr8; -- invalid
-- Step6：验证带有非法字符的输入
SELECT '08-00-2b-01-02-03-04-05-06-07'::macaddr8; -- invalid
-- Step7：验证混合格式的输入
SELECT '08002b:01020304050607'::macaddr8; -- invalid
-- Step8：验证无分隔符的输入
SELECT '08002b01020304050607'::macaddr8; -- invalid
-- Step9：验证带有非法字符的输入
SELECT '0z002b0102030405'::macaddr8; -- invalid
-- Step10：验证带有非法字符的输入
SELECT '08002b010203xyza'::macaddr8; -- invalid
-- 预期结果：所有查询均失败，报错无效的macaddr8格式

