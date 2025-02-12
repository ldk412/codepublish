-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名统计信息，预期失败（名称冲突）
ALTER STATISTICS alt_stat1 RENAME TO alt_stat2;   -- failed (name conflict)
-- ERROR:  statistics object "alt_stat2" already exists in schema "alt_nsp1"