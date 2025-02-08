-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 RESET 操作，预期成功
ALTER TABLE reloptions_test RESET (fillfactor);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test'::regclass;