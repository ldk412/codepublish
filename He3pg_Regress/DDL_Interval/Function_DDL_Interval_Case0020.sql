-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 设置时间间隔格式为 ISO 8601 风格，成功
SET IntervalStyle TO iso_8601;

-- 测试 ISO 8601 风格的时间间隔输入，成功
SELECT interval 'P0Y' AS "zero";
SELECT interval 'P1Y2M' AS "a year 2 months";
SELECT interval 'P1W' AS "a week";
SELECT interval 'P1DT2H3M4S' AS "a bit over a day";
SELECT interval 'P1Y2M3DT4H5M6.7S' AS "all fields";
SELECT interval 'P-1Y-2M-3DT-4H-5M-6.7S' AS "negative";
SELECT interval 'PT-0.1S' AS "fractional second";