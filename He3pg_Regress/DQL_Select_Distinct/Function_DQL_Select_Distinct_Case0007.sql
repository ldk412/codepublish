-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例7：测试 SELECT DISTINCT 查询，成功
EXPLAIN (VERBOSE, COSTS OFF)
SELECT count(*) FROM
  (SELECT DISTINCT two, four, two FROM tenk1) ss;
-- 预期结果：
--                        QUERY PLAN                       
-- --------------------------------------------------------
--  Aggregate
--    Output: count(*)
--    ->  HashAggregate
--          Output: tenk1.two, tenk1.four, tenk1.two
--          Group Key: tenk1.two, tenk1.four, tenk1.two
--          ->  Seq Scan on public.tenk1
--                Output: tenk1.two, tenk1.four, tenk1.two

