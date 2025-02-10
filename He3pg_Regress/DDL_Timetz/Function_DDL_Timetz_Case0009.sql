-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 9：查询大于特定时间的数据，预期成功
SELECT f1 AS "Seven" FROM TIMETZ_TBL WHERE f1 > '05:06:07-07';

