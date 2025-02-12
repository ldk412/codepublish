-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改聚合函数模式，成功
ALTER AGGREGATE alt_agg2(int) SET SCHEMA alt_nsp2;  -- OK