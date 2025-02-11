-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试时禁用领导者参与，但无可用工作者（因此，尽管设置了禁用，领导者仍需运行计划）。
-- 预期：成功

set max_parallel_workers = 0;
explain (costs off)
  select count(*) from tenk1 where stringu1 = 'GRAAAA';
select count(*) from tenk1 where stringu1 = 'GRAAAA';

reset max_parallel_workers;
reset parallel_leader_participation;

-- 预期输出
-- Aggregate
--   ->  Seq Scan on tenk1
--         Filter: (stringu1 = 'GRAAAA'::name)