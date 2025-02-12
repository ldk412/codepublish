-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改统计信息的模式，预期失败（名称冲突）
ALTER STATISTICS alt_stat2 SET SCHEMA alt_nsp2;		-- failed (name conflict)
-- ERROR:  statistics object "alt_stat2" already exists in schema "alt_nsp2"