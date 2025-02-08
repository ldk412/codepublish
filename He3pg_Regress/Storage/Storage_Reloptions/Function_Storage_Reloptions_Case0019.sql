-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 创建索引并验证存储参数，预期成功
CREATE INDEX reloptions_test_idx ON reloptions_test (s) WITH (fillfactor=30);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test_idx'::regclass;