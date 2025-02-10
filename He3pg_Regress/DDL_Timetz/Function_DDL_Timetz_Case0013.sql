-- @testpoint: Regress, Function, DDL_Timetz
-- @owner: chaiziqi

-- 测试用例 13：检查边缘情况（预期成功）
-- 时间值超出范围后，默认显示00:00:00 -07:00
SELECT '23:59:59.9999999 PDT'::timetz;

