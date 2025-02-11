-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试并行索引扫描。
-- 预期成功

explain (costs off)
	select  count(*) from tenk1 where thousand > 95;
select  count(*) from tenk1 where thousand > 95;