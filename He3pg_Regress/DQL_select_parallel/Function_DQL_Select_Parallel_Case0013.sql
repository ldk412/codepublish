-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试prepared
-- 预期成功

prepare tenk1_count(integer) As select  count((unique1)) from tenk1 where hundred > $1;
explain (costs off) execute tenk1_count(1);
execute tenk1_count(1);
deallocate tenk1_count;