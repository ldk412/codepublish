-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试 EXISTS 简化与 LIMIT，成功
explain (costs off)
select * from int4_tbl o where not exists
  (select 1 from int4_tbl i where i.f1=o.f1 limit 1);