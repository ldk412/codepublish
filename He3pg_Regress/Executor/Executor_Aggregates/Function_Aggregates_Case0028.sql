-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 解释查询计划，成功
explain (costs off)
  select 1 from tenk1
   where (hundred, thousand) in (select twothousand, twothousand from onek);