-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 15：测试时间戳的时区行为
-- 用例描述：测试时间戳的时区行为。
-- Step1：设置时区
SET TIME ZONE 'America/New_York';
SET TIME ZONE '-1.5';
-- Step2：测试时区行为
SHOW TIME ZONE;
SELECT '2012-12-12 12:00'::timestamptz;
SELECT '2012-12-12 12:00 America/New_York'::timestamptz;
-- Step3：重置时区
RESET TIME ZONE;
-- 预期结果：所有查询成功
测试用例 16：清理测试表

