-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 ALTER INDEX 修改存储参数，预期成功
ALTER INDEX reloptions_test_idx SET (fillfactor=40);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test_idx'::regclass;