-- @testpoint: Regress, Function, UTILS_SystemView
-- @owner: wuxiaofeng 
-- 用例描述14：检查 pg_timezone_abbrevs 的数量（India 时区）
-- 预期结果：成功（查询结果应为 true）
SET timezone_abbreviations = 'India';
SELECT count(DISTINCT utc_offset) >= 24 AS ok FROM pg_timezone_abbrevs;