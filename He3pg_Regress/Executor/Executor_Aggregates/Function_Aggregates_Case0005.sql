-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 验证空值输入对 sum 的影响，成功
select sum(null::int4) from generate_series(1,3);

-- 验证空值输入对 avg 的影响，成功
select avg(null::int4) from generate_series(1,3);

-- 验证 NaN 输入对 sum 的影响，成功
select sum('NaN'::numeric) from generate_series(1,3);

-- 验证 NaN 输入对 avg 的影响，成功
select avg('NaN'::numeric) from generate_series(1,3);