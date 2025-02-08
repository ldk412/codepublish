-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 OIDS 选项，预期失败，不支持WITHOID
DROP TABLE reloptions_test;
CREATE TABLE reloptions_test(i INT) WITH (fillfactor=20, oids=true);
SELECT reloptions, relhasoids FROM pg_class WHERE oid = 'reloptions_test'::regclass;