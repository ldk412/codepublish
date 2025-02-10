-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 20：测试非法的时间加法操作（预期失败）
-- 这种情况应该失败，因为时间与时间的加法操作是非法的
-- SELECT f1 + time with time zone '00:01' AS "Illegal" FROM TIMETZ_TBL;

