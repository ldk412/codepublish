-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例3：验证macaddr8类型在不同格式下的无效输入（混合场景）
-- 用例描述：验证macaddr8类型在混合格式下的无效输入，测试是否能正确拒绝
-- Step1：验证带有非法分隔符的输入
SELECT '08:00-2b:01:02:03:04:05'::macaddr8; -- invalid
-- Step2：验证带有非法分隔符的输入
SELECT '08:00-2b:01:02:03:04:05'::macaddr8; -- invalid
-- Step3：验证带有非法分隔符的输入
SELECT '08:00:2b:01.02:03:04:05'::macaddr8; -- invalid
-- Step4：验证带有非法分隔符的输入
SELECT '08:00:2b:01.02:03:04:05'::macaddr8; -- invalid
-- 预期结果：所有查询均失败，报错无效的macaddr8格式

