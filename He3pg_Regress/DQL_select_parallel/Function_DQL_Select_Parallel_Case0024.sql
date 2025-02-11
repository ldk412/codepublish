-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试 Gather Merge（聚集合并）功能。
-- 预期成功

set enable_hashagg = false;

-- 解释查询计划
explain (costs off)
   select count(*) from tenk1 group by twenty;

-- 执行查询并返回结果
select count(*) from tenk1 group by twenty;