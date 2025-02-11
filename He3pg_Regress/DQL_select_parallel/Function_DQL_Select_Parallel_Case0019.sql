-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 环境准备
reset enable_seqscan;
set enable_indexonlyscan to off;
set enable_indexscan to off;
alter table tenk1 set (parallel_workers = 0);
alter table tenk2 set (parallel_workers = 1);

-- 测试在底层有并行节点的 Limit 节点的重扫描情况。
explain (costs off)
select count(*) from tenk1
  left join (select tenk2.unique1 from tenk2 order by 1 limit 1000) ss
  on tenk1.unique1 < ss.unique1 + 1
  where tenk1.unique1 < 2;
-- 预期输出：
-- Aggregate
--   ->  Nested Loop Left Join
--         Join Filter: (tenk1.unique1 < (tenk2.unique1 + 1))
--         ->  Seq Scan on tenk1
--               Filter: (unique1 < 2)
--         ->  Materialize
--               ->  Limit
--                     ->  Sort
--                           Sort Key: tenk2.unique1
--                           ->  Seq Scan on tenk2
select count(*) from tenk1
  left join (select tenk2.unique1 from tenk2 order by 1 limit 1000) ss
  on tenk1.unique1 < ss.unique1 + 1
  where tenk1.unique1 < 2;