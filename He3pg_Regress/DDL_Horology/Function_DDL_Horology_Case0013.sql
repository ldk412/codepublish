-- @testpoint: Regress, Function, DDL_Horology
-- @owner: zhangwenlin

-- 测试用例 13：测试时间戳的格式化
-- 用例描述：测试时间戳的格式化。
-- Step1：测试时间戳的格式化
SELECT to_timestamp('0097/Feb/16 --> 08:14:30', 'YYYY/Mon/DD --> HH:MI:SS');
SELECT to_timestamp('97/2/16 8:14:30', 'FMYYYY/FMMM/FMDD FMHH:FMMI:FMSS');
SELECT to_timestamp('1985 January 12', 'YYYY FMMonth DD');
-- 预期结果：所有查询成功


