-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改统计信息的所有者，预期失败（不是所有者）
ALTER STATISTICS alt_stat3 OWNER TO regress_alter_generic_user2; -- failed (not owner)