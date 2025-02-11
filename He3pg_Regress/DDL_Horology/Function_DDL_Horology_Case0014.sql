-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 14：测试时间戳的错误格式化
-- 用例描述：测试时间戳的错误格式化。
-- Step1：测试错误的格式化
-- SELECT to_timestamp('19971', 'YYYYMMDD'); -- 预期失败
-- SELECT to_timestamp('19971)24', 'YYYYMMDD'); -- 预期失败
-- SELECT to_timestamp('Friday 1-January-1999', 'DY DD MON YYYY'); -- 预期失败
-- 预期结果：所有查询失败
测试用例 15：测试时间戳的时区行为

