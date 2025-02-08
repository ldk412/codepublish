-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 9：查询小于 '00:00' 的值，预期成功（无结果）
SELECT f1 AS "None" FROM TIME_TBL WHERE f1 < '00:00';

