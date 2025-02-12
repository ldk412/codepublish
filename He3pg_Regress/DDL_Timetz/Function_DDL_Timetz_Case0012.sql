-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 12：检查边缘情况，预期成功
SELECT '23:59:59.999999 PDT'::timetz;

