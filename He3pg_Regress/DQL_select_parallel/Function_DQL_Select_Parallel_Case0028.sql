-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试 Gather Merge（聚集合并）的重扫描行为，预期成功
set enable_material = false; -- 禁用物化，以确保重扫描行为可以被观察到

-- 解释查询计划
explain (costs off)
select * from
  (select string4, count(unique2)
   from tenk1 group by string4 order by string4) ss
  right join (values (1),(2),(3)) v(x) on true;

-- 执行查询并返回结果
select * from
  (select string4, count(unique2)
   from tenk1 group by string4 order by string4) ss
  right join (values (1),(2),(3)) v(x) on true;

-- 恢复默认的物化设置
reset enable_material;

-- 恢复默认的哈希聚合设置（如果之前被修改过）
reset enable_hashagg;