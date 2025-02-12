-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试带有 LIMIT 的 Gather Merge（聚集合并）操作
-- 预期成功
explain (costs off)
  select fivethous from tenk1 order by fivethous limit 4;

select fivethous from tenk1 order by fivethous limit 4;