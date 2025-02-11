-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作族的所有者，预期失败（不是所有者）
ALTER OPERATOR FAMILY alt_opf3 USING hash OWNER TO regress_alter_generic_user2;  -- failed (not owner)