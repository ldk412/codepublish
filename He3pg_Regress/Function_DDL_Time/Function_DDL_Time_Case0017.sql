-- @testpoint: Regress, Function, DDL_Time
-- @owner: chaiziqi

-- 测试用例 17：检查边界情况（不允许），预期失败
-- 查询失败：超出时间范围
SELECT '24:01:00'::time;  -- 不允许

