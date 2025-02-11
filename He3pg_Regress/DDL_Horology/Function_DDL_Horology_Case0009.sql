-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 9：测试时间与时间间隔的算术运算
-- 用例描述：测试时间与时间间隔的加法和减法运算。
-- Step1：测试时间与时间间隔的加减
SELECT CAST(time '01:02' AS interval) AS "+01:02";
SELECT CAST(interval '02:03' AS time) AS "02:03:00";
SELECT time '01:30' + interval '02:01' AS "03:31:00";
SELECT time '01:30' - interval '02:01' AS "23:29:00";
-- 预期结果：所有查询成功
测试用例 10：测试时间与时间间隔的时区运算

