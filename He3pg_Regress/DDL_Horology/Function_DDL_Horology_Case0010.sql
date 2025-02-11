-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 10：测试时间与时间间隔的时区运算
-- 用例描述：测试时间与时间间隔的时区运算。
-- Step1：测试时间与时间间隔的时区运算
SELECT time with time zone '01:30-08' - interval '02:01' AS "23:29:00-08";
SELECT time with time zone '02:30-08' + interval '36:01' AS "14:31:00-08";
-- 预期结果：所有查询成功
测试用例 11：测试时间戳的 OVERLAPS 运算

