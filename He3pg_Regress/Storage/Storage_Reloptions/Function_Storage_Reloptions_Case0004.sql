-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证不存在的选项，预期失败
CREATE TABLE reloptions_test2(i INT) WITH (not_existing_option=2);
-- ERROR:  unrecognized parameter "not_existing_option"
CREATE TABLE reloptions_test2(i INT) WITH (not_existing_namespace.fillfactor=2);
-- ERROR:  unrecognized parameter namespace "not_existing_namespace"