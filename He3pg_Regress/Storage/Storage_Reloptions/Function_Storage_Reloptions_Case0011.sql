-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 RESET 操作导致列为空，预期成功
ALTER TABLE reloptions_test RESET (autovacuum_enabled, autovacuum_analyze_scale_factor);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test'::regclass AND reloptions IS NULL;