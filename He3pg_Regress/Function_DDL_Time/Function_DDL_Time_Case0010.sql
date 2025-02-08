-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 10：查询大于等于 '00:00' 的值，预期成功（所有结果）
SELECT f1 AS "Eight" FROM TIME_TBL WHERE f1 >= '00:00';

