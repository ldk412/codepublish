-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 并行追加计划（仅包含非部分子计划）
alter table a_star set (parallel_workers = 0);
alter table b_star set (parallel_workers = 0);
alter table e_star set (parallel_workers = 0);
alter table f_star set (parallel_workers = 0);
explain (costs off)
  select round(avg(aa)), sum(aa) from a_star;
select round(avg(aa)), sum(aa) from a_star a3;

-- 预期输出
-- Aggregate
--   ->  Append
--         ->  Seq Scan on a_star a_star_1
--         ->  Seq Scan on b_star a_star_2
--         ->  Seq Scan on c_star a_star_3
--         ->  Seq Scan on d_star a_star_4
--         ->  Seq Scan on e_star a_star_5
--         ->  Seq Scan on f_star a_star_6

select round(avg(aa)), sum(aa) from a_star a3;
-- 预期输出
--  round | sum 
-- -------+-----
--     14 | 355