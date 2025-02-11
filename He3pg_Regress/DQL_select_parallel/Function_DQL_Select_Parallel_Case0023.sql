-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试并行归并连接路径。
-- 预期成功

set enable_hashjoin to off; -- 禁用哈希连接
set enable_nestloop to off; -- 禁用嵌套循环连接

-- 解释查询计划
explain (costs off)
	select count(*) from tenk1, tenk2 where tenk1.unique1 = tenk2.unique1;

-- 执行查询并返回结果
select count(*) from tenk1, tenk2 where tenk1.unique1 = tenk2.unique1;

-- 恢复默认的哈希连接和嵌套循环连接设置
reset enable_hashjoin;
reset enable_nestloop;