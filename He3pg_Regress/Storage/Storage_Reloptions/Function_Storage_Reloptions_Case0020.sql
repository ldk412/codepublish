-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证索引的无效选项，预期失败
CREATE INDEX reloptions_test_idx ON reloptions_test (s) WITH (not_existing_option=2);
-- ERROR:  unrecognized parameter "not_existing_option"
CREATE INDEX reloptions_test_idx ON reloptions_test (s) WITH (not_existing_ns.fillfactor=2);
-- ERROR:  unrecognized parameter namespace "not_existing_ns"