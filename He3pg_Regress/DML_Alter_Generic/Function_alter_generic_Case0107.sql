-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建统计信息，成功 
DROP STATISTICS IF EXISTS alt_stat1;
DROP STATISTICS IF EXISTS alt_stat2;
CREATE STATISTICS alt_stat1 ON a, b FROM alt_regress_1;
CREATE STATISTICS alt_stat2 ON a, b FROM alt_regress_1;