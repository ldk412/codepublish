-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 8：测试时间戳的 DST 转换
-- 用例描述：测试时间戳在夏令时（DST）变化时的转换。
-- Step1：设置非标准时区
SET TIME ZONE 'CST7CDT,M4.1.0,M10.5.0';
-- Step2：测试 DST 转换
SELECT timestamp with time zone '2005-04-02 12:00-07' + interval '1 day' AS "Apr 3, 12:00";
SELECT timestamp with time zone '2005-04-02 12:00-07' + interval '24 hours' AS "Apr 3, 13:00";
SELECT timestamp with time zone '2005-04-03 12:00-06' - interval '1 day' AS "Apr 2, 12:00";
SELECT timestamp with time zone '2005-04-03 12:00-06' - interval '24 hours' AS "Apr 2, 11:00";
-- Step3：重置时区
RESET TIME ZONE;
-- 预期结果：所有查询成功
测试用例 9：测试时间与时间间隔的算术运算

