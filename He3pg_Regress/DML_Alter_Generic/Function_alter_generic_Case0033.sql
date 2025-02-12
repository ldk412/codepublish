-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改操作族的所有者，预期失败（没有角色成员资格）
ALTER OPERATOR FAMILY alt_opf2 USING hash OWNER TO regress_alter_generic_user2;  -- failed (no role membership)