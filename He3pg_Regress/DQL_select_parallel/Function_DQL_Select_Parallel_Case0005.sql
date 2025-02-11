-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 禁用并行追加计划（仅包含非部分子计划）
alter table a_star reset (parallel_workers);
alter table b_star reset (parallel_workers);
alter table c_star reset (parallel_workers);
alter table d_star reset (parallel_workers);
alter table e_star reset (parallel_workers);
alter table f_star reset (parallel_workers);
set enable_parallel_append to off;
explain (costs off)
  select round(avg(aa)), sum(aa) from a_star;

-- 预期输出
-- Aggregate
--   ->  Append
--         ->  Seq Scan on a_star a_star_1
--         ->  Seq Scan on b_star a_star_2
--         ->  Seq Scan on c_star a_star_3
--         ->  Seq Scan on d_star a_star_4
--         ->  Seq Scan on e_star a_star_5
--         ->  Seq Scan on f_star a_star_6

select round(avg(aa)), sum(aa) from a_star a4;

-- 预期输出
--  round | sum 
-- -------+-----
--     14 | 355

-- 重置并行追加
reset enable_parallel_append;