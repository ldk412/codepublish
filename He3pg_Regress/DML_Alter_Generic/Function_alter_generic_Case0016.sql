-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改聚合函数所有者，成功
ALTER AGGREGATE alt_agg2(int) OWNER TO regress_alter_generic_user3;  -- OK