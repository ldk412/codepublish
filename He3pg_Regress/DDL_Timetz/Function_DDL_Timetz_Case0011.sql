-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 11：查询大于等于特定时间的数据，预期成功
SELECT f1 AS "Ten" FROM TIMETZ_TBL WHERE f1 >= '00:00-07';

