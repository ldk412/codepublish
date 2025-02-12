-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改统计信息的模式，成功
ALTER STATISTICS alt_stat2 SET SCHEMA alt_nsp2;    -- OK