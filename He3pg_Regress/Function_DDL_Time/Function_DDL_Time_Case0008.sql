-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 8：查询大于特定时间的值，预期成功
SELECT f1 AS "Five" FROM TIME_TBL WHERE f1 > '05:06:07';

