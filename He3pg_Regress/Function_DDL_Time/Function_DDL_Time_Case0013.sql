-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 13：检查边界情况（四舍五入），预期成功
SELECT '23:59:60'::time;  -- 四舍五入

