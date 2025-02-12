-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改统计信息的所有者，预期成功
ALTER STATISTICS alt_stat2 OWNER TO regress_alter_generic_user2;  -- failed (no role membership)
-- ERROR:  must be member of role "regress_alter_generic_user2"