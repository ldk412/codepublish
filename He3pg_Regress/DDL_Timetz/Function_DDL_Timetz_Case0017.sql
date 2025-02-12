-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 17：检查边缘情况（预期失败）
-- 这种情况应该失败，因为时间值超出范围
-- SELECT '23:59:60.01 PDT'::timetz;

