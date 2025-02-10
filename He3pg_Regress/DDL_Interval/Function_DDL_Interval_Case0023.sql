-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin 
-- 测试用例：测试几个自8.3版本以来有所改变的舍入情况
-- 预期：成功
SET IntervalStyle to postgres_verbose;
select interval '-10 mons -3 days +03:55:06.70';
select interval '1 year 2 mons 3 days 04:05:06.699999';
select interval '0:0:0.7', interval '@ 0.70 secs', interval '0.7 seconds';
