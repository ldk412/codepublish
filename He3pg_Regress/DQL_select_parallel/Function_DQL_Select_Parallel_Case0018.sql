-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 环境准备
set enable_material = false;

-- 测试重扫描（rescan）
-- 预期成功

explain (costs off)
select * from
  (select count(unique1) from tenk1 where hundred > 10) ss
  right join (values (1),(2),(3)) v(x) on true;

-- 预期输出
-- Nested Loop Left Join
--   ->  Values Scan on "*VALUES*"
--   ->  Aggregate
--         ->  Seq Scan on tenk1
--               Filter: (hundred > 10)
select * from
  (select count(unique1) from tenk1 where hundred > 10) ss
  right join (values (1),(2),(3)) v(x) on true;

explain (costs off)
select * from
  (select count(*) from tenk1 where thousand > 99) ss
  right join (values (1),(2),(3)) v(x) on true;

-- 预期输出
-- Nested Loop Left Join
--   ->  Values Scan on "*VALUES*"
--   ->  Aggregate
--         ->  Seq Scan on tenk1
--               Filter: (thousand > 99)

select * from
  (select count(*) from tenk1 where thousand > 99) ss
  right join (values (1),(2),(3)) v(x) on true;