-- @testpoint: Regress, Function, DDL_Interval
-- @owner: zhangwenlin
-- 测试用例：数值构造函数
-- 预期：成功
select make_interval(years := 2);
select make_interval(years := 1, months := 6);
select make_interval(years := 1, months := -1, weeks := 5, days := -7, hours := 25, mins := -180);

-- 预期：成功
select make_interval() = make_interval(years := 0, months := 0, weeks := 0, days := 0, mins := 0, secs := 0.0);
select make_interval(hours := -2, mins := -10, secs := -25.3);

-- 预期：失败（因为'inf'无法转换为整数）
-- select make_interval(years := 'inf'::float::int);-- 预期：失败（因为'NaN'无法转换为整数）
-- select make_interval(months := 'NaN'::float::int);-- 预期：失败（因为PostgreSQL不支持'inf'作为秒数）
-- select make_interval(secs := 'inf');-- 预期：失败（因为PostgreSQL不支持'NaN'作为秒数）
select make_interval(secs := 7e12);