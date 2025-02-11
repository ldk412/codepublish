-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改函数所有者，预期失败（不是聚合函数）
ALTER AGGREGATE alt_func1(int) OWNER TO regress_alter_generic_user3;  -- failed (not aggregate)