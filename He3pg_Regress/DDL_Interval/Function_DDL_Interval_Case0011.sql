-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试 justify_hours() 函数，成功
SELECT justify_hours(interval '6 months 3 days 52 hours 3 minutes 2 seconds') as "6 mons 5 days 4 hours 3 mins 2 seconds";

-- 测试 justify_days() 函数，成功
SELECT justify_days(interval '6 months 36 days 5 hours 4 minutes 3 seconds') as "7 mons 6 days 5 hours 4 mins 3 seconds";

-- 测试 justify_interval() 函数，成功
SELECT justify_interval(interval '1 month -1 hour') as "1 month -1 hour";