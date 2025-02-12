-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改转换所有者，成功
ALTER CONVERSION alt_conv2 OWNER TO regress_alter_generic_user3;  -- OK