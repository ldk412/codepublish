-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 简单创建表并验证存储参数，预期成功
DROP TABLE IF EXISTS reloptions_test;
CREATE TABLE reloptions_test(i INT) WITH (fillfactor=30, autovacuum_enabled = false, autovacuum_analyze_scale_factor = 0.2);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test'::regclass;