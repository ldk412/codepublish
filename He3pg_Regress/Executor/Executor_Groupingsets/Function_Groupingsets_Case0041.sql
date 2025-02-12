-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 用例描述：测试背包问题，验证在有限的内存下，查询的执行计划是否正确。

-- 测试背包问题
set enable_indexscan = false;
set work_mem = '64kB';
explain (costs off)
  select unique1,
         count(two), count(four), count(ten),
         count(hundred), count(thousand), count(twothousand),
         count(*)
    from tenk1 group by grouping sets (unique1,twothousand,thousand,hundred,ten,four,two);

-- 预期结果：查询能够正常执行，且执行计划在不同内存设置下表现正确。