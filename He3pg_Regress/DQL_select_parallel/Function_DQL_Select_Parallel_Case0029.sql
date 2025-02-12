-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 检查并行化的 int8 类型聚合操作
-- 预期成功

explain (costs off)
select avg(unique1::int8) from tenk1;

select avg(unique1::int8) from tenk1;