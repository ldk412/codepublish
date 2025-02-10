-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 测试外层聚合函数，成功
select ten, sum(distinct four) from onek a
group by ten
having exists (select 1 from onek b where sum(distinct a.four) = b.four);

-- 测试外层聚合函数，预期失败（子查询中包含聚合函数）
-- select ten, sum(distinct four) from onek a
-- group by ten
-- having exists (select 1 from onek b
--                where sum(distinct a.four + b.four) = b.four);--fail