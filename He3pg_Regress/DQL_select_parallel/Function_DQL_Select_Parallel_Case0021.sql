-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 环境准备
DO $$
BEGIN
 SET effective_io_concurrency = 50;
EXCEPTION WHEN invalid_parameter_value THEN
END $$;
set work_mem='64kB';  -- 设置较小的工作内存以强制产生丢失页。

explain (costs off)
	select count(*) from tenk1, tenk2 where tenk1.hundred > 1 and tenk2.thousand=0;
-- 预期输出：
-- Aggregate
--   ->  Nested Loop
--         ->  Seq Scan on tenk1
--               Filter: (hundred > 1)
--         ->  Materialize
--               ->  Seq Scan on tenk2
--                     Filter: (thousand = 0)


-- 测试预读取功能
-- 预期成功
select count(*) from tenk1, tenk2 where tenk1.hundred > 1 and tenk2.thousand=0;
create table bmscantest (a int, t text);
insert into bmscantest select r, 'fooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo' FROM generate_series(1,100000) r;
create index i_bmtest ON bmscantest(a);
select count(*) from bmscantest where a>1;