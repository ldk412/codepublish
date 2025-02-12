-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改函数所有者，成功
ALTER FUNCTION alt_func2(int) OWNER TO regress_alter_generic_user3;  -- OK