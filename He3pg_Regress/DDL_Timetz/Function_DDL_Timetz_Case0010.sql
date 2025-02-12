-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 10：查询小于特定时间的数据（预期成功）
-- 因为时间值无效，这种情况查询结果为空
SELECT f1 AS "None" FROM TIMETZ_TBL WHERE f1 < '00:00-07';

