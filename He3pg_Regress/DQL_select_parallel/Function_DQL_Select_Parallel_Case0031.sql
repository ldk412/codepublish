-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试在没有工作进程（0 worker）时的 Gather Merge（聚集合并）操作
-- 预期成功
set max_parallel_workers = 0; 
explain (costs off)
   select string4 from tenk1 order by string4 limit 5;

select string4 from tenk1 order by string4 limit 5;