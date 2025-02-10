-- @testpoint: Regress, Function, DDL_Tidscan
-- @owner: chaiziqi

-- 测试用例7：从子查询中提取tid等值条件，预期成功
EXPLAIN (COSTS OFF)
SELECT ctid, * FROM tidscan
WHERE (id = 3 AND ctid IN ('(0,2)', '(0,3)')) OR (ctid = '(0,1)' AND id = 1);

