-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改转换所有者，预期失败（没有角色成员资格）
ALTER CONVERSION alt_conv2 OWNER TO regress_alter_generic_user2;  -- failed (no role membership)