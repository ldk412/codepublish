-- @testpoint: Regress, Function, DDL_Tidscan
-- @owner: chaiziqi

-- 测试用例5：使用ctid与数组进行等值查询（tidscan），预期成功
EXPLAIN (COSTS OFF)
SELECT ctid, * FROM tidscan WHERE ctid = ANY(ARRAY['(0,1)', '(0,2)']::tid[]);

