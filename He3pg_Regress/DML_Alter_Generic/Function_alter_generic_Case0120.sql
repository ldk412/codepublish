-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改统计信息的模式，预期失败（不是所有者）
ALTER STATISTICS alt_stat3 SET SCHEMA alt_nsp2;		-- failed (not owner)
-- ERROR:  must be owner of statistics object alt_stat3