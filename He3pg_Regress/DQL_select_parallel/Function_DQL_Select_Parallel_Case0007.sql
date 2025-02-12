-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 当子路径依赖于外层参数时，不应使用并行追加操作。

create table part_pa_test(a int, b int) partition by range(a);
create table part_pa_test_p1 partition of part_pa_test for values from (minvalue) to (0);
create table part_pa_test_p2 partition of part_pa_test for values from (0) to (maxvalue);
explain (costs off)
	select (select max((select pa1.b from part_pa_test pa1 where pa1.a = pa2.a)))
	from part_pa_test pa2;
drop table part_pa_test;

-- 预期输出
-- Aggregate
--   ->  Append
--         ->  Seq Scan on part_pa_test_p1 pa2_1
--         ->  Seq Scan on part_pa_test_p2 pa2_2
--   SubPlan 2
--     ->  Result
--   SubPlan 1
--     ->  Append
--           ->  Seq Scan on part_pa_test_p1 pa1_1
--                 Filter: (a = pa2.a)
--           ->  Seq Scan on part_pa_test_p2 pa1_2
--                 Filter: (a = pa2.a)
