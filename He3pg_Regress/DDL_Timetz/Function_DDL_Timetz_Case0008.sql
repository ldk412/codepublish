-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 8：查询小于特定时间的数据，预期成功
SELECT f1 AS "Three" FROM TIMETZ_TBL WHERE f1 < '05:06:07-07';

