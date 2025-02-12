-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 环境准备
set enable_seqscan to off;
set enable_bitmapscan to off;

-- 测试并行索引扫描
-- 预期成功

explain (costs off)
	select  count((unique1)) from tenk1 where hundred > 1;
select  count((unique1)) from tenk1 where hundred > 1;