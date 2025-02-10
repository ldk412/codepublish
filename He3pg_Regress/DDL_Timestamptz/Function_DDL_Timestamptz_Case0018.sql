-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例18：验证时间戳的边界值，预期成功
SELECT '4714-11-24 00:00:00+00 BC'::timestamptz;
SELECT '4714-11-23 16:00:00-08 BC'::timestamptz;
SELECT 'Sun Nov 23 16:00:00 4714 PST BC'::timestamptz;
-- 预期失败：超出时间戳范围
-- SELECT '4714-11-23 23:59:59+00 BC'::timestamptz;
