-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 设置时间间隔格式为 PostgreSQL 风格，成功
SET IntervalStyle TO postgres;

-- 测试 PostgreSQL 风格的时间间隔输入，成功
SELECT interval '+1 -1:00:00';
SELECT interval '-1 +1:00:00';
SELECT interval '+1-2 -3 +4:05:06.789';
SELECT interval '-1-2 +3 -4:05:06.789';