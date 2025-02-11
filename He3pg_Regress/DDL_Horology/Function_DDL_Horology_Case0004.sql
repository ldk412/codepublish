-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 4：测试日期和时间的算术运算
-- 用例描述：测试日期和时间的加法和减法运算。
-- Step1：测试日期与时间的加法
SELECT date '1981-02-03' + time '04:05:06' AS "Date + Time";
SELECT date '1991-02-03' + time with time zone '04:05:06 PST' AS "Date + Time PST";
SELECT date '2001-02-03' + time with time zone '04:05:06 UTC' AS "Date + Time UTC";
-- Step2：测试日期与时间间隔的加减
SELECT date '1991-02-03' + interval '2 years' AS "Add Two Years";
SELECT date '2001-12-13' - interval '2 years' AS "Subtract Two Years";
-- Step3：测试日期与时间的减法（应失败）
-- SELECT date '1991-02-03' - time '04:05:06' AS "Subtract Time"; -- 预期失败
-- SELECT date '1991-02-03' - time with time zone '04:05:06 UTC' AS "Subtract Time UTC"; -- 预期失败
-- 预期结果：加法成功，减法失败
测试用例 5：测试时间戳与时间间隔的算术运算

