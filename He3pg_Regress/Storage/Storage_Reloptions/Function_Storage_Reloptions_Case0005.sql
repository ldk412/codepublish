-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证无效的值类型，预期失败
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor=30.5);
-- ERROR:  invalid value for integer option "fillfactor": 30.5
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor='string');
-- ERROR:  invalid value for integer option "fillfactor": string
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor=true);
-- ERROR:  invalid value for integer option "fillfactor": true
CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_enabled=12);
-- ERROR:  invalid value for boolean option "autovacuum_enabled": 12
CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_enabled=30.5);
-- ERROR:  invalid value for boolean option "autovacuum_enabled": 30.5
CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_enabled='string');
-- ERROR:  invalid value for boolean option "autovacuum_enabled": string
CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_analyze_scale_factor='string');
-- ERROR:  invalid value for floating point option "autovacuum_analyze_scale_factor": string
CREATE TABLE reloptions_test2(i INT) WITH (autovacuum_analyze_scale_factor=true);
-- ERROR:  invalid value for floating point option "autovacuum_analyze_scale_factor": true