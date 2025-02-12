-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试窗口函数计算不能被推送到工作进程中。
-- 预期成功

explain (costs off, verbose)
  select count(*) from tenk1 a where (unique1, two) in
    (select unique1, row_number() over() from tenk1 b);