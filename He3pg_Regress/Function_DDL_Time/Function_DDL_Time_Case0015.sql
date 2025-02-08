-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 15：检查边界情况（不允许），预期失败
-- 查询失败：超出时间范围
SELECT '24:00:00.01'::time;  -- 不允许

