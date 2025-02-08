-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试 IN-join 处理与子查询提升的交互，成功
select count(*) from
  (select 1 from tenk1 a
   where unique1 IN (select distinct hundred from tenk1 b)) ss;