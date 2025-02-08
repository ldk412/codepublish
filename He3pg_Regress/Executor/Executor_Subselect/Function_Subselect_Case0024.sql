-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试类型推导，成功
explain (verbose, costs off) select '42' union all select '43';