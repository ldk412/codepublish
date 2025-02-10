-- @testpoint: Regress, Function, DDL_Tidscan
-- @owner: chaiziqi

-- 测试用例4：使用ctid进行等值查询（tidscan），预期成功
EXPLAIN (COSTS OFF)
SELECT ctid, * FROM tidscan WHERE '(0,1)' = ctid;

