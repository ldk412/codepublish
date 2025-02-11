-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试目标列表中序列生成函数（SRF，Set-Returning Functions）的处理
-- 预期成功

-- 解释查询计划
explain (costs off)
   select count(*), generate_series(1,2) from tenk1 group by twenty;

-- 执行查询并返回结果
select count(*), generate_series(1,2) from tenk1 group by twenty;