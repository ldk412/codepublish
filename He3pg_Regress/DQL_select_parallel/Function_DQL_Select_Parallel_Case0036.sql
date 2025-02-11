-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 子查询中的 LIMIT/OFFSET 不能被推送到工作进程中。
-- 预期成功

explain (costs off)
  select * from tenk1 a where two in
    (select two from tenk1 b where stringu1 like '%AAAA' limit 3);