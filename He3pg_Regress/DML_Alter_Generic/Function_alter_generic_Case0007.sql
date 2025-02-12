-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改函数模式，预期失败（不是聚合函数）
ALTER AGGREGATE alt_func1(int) SET SCHEMA alt_nsp2;  -- failed (not aggregate)