-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 设置时间间隔格式为 SQL 标准，成功
SET IntervalStyle TO sql_standard;

-- 测试 SQL 标准格式的时间间隔输入，成功
SELECT interval '0' AS "zero";
SELECT interval '1-2' year to month AS "year-month";
SELECT interval '1 2:03:04' day to second AS "day-time";
SELECT -interval '1-2' AS "negative year-month";
SELECT -interval '1 2:03:04' AS "negative day-time";