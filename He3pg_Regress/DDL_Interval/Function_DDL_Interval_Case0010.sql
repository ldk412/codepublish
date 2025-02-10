-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试长时间间隔输入，成功
SELECT '4 millenniums 5 centuries 4 decades 1 year 4 months 4 days 17 minutes 31 seconds'::interval;

-- 测试长时间间隔输出，成功
SELECT '100000000y 10mon -1000000000d -100000h -10min -10.000001s ago'::interval;