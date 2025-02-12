-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作族的所有者，预期成功
ALTER OPERATOR FAMILY alt_opf2 USING hash OWNER TO regress_alter_generic_user3;  -- failed (no role membership)