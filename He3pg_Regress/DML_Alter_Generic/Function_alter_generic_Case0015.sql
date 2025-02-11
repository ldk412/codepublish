-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改聚合函数所有者，预期失败（没有角色成员资格）
ALTER AGGREGATE alt_agg2(int) OWNER TO regress_alter_generic_user2;  -- failed (no role membership)