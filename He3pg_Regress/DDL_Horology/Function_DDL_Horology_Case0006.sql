-- @testpoint: Regress, Function, DDL_Horology
-- @owner: chaiziqi

-- 测试用例 6：测试时间戳的特殊值
-- 用例描述：测试时间戳的特殊值，如“today”、“yesterday”、“tomorrow”。
-- Step1：测试特殊值
SELECT (timestamp without time zone 'today' = (timestamp without time zone 'yesterday' + interval '1 day')) AS "True";
SELECT (timestamp without time zone 'today' = (timestamp without time zone 'tomorrow' - interval '1 day')) AS "True";
-- 预期结果：所有查询返回 True
测试用例 7：测试时间戳的时区转换

