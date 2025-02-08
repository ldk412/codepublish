-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 简单 ALTER TABLE 操作，预期成功
ALTER TABLE reloptions_test SET (fillfactor=31, autovacuum_analyze_scale_factor = 0.3);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test'::regclass;