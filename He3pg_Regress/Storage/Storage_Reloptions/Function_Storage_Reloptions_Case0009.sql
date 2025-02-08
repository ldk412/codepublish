-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 设置布尔选项为 true 而不指定值，预期成功
ALTER TABLE reloptions_test SET (autovacuum_enabled, fillfactor=32);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test'::regclass;