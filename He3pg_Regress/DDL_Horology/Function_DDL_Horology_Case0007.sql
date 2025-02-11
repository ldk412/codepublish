-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 7：测试时间戳的时区转换
-- 用例描述：测试时间戳在不同时间区的转换。
-- Step1：测试时区转换
SELECT timestamp with time zone '1996-03-01' - interval '1 second' AS "Feb 29";
SELECT timestamp with time zone '1999-03-01' - interval '1 second' AS "Feb 28";
SELECT timestamp with time zone '2000-03-01' - interval '1 second' AS "Feb 29";
SELECT timestamp with time zone '1999-12-01' + interval '1 month - 1 second' AS "Dec 31";
-- 预期结果：所有查询成功
测试用例 8：测试时间戳的 DST 转换

