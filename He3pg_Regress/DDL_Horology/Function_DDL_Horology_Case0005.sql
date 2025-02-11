-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 5：测试时间戳与时间间隔的算术运算
-- 用例描述：测试时间戳与时间间隔的加法和减法运算。
-- Step1：测试时间戳与时间间隔的加减
SELECT timestamp without time zone '1996-03-01' - interval '1 second' AS "Feb 29";
SELECT timestamp without time zone '1999-03-01' - interval '1 second' AS "Feb 28";
SELECT timestamp without time zone '2000-03-01' - interval '1 second' AS "Feb 29";
SELECT timestamp without time zone '1999-12-01' + interval '1 month - 1 second' AS "Dec 31";
-- 预期结果：所有查询成功
测试用例 6：测试时间戳的特殊值

