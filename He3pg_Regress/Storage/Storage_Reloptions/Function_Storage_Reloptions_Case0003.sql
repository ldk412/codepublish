-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证超出范围的 autovacuum_analyze_scale_factor 值，预期失败
CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_analyze_scale_factor = -10.0);
-- ERROR:  value -10.0 out of bounds for option "autovacuum_analyze_scale_factor"
-- DETAIL:  Valid values are between "0.000000" and "100.000000".
 CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_analyze_scale_factor = 110.0);
-- ERROR:  value 110.0 out of bounds for option "autovacuum_analyze_scale_factor"
-- DETAIL:  Valid values are between "0.000000" and "100.000000".