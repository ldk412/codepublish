-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证不存在的 TOAST 选项，预期失败
DROP TABLE IF EXISTS reloptions_test2;
CREATE TABLE reloptions_test2 (i int) WITH (toast.not_existing_option = 42);
-- ERROR:  unrecognized parameter "not_existing_option"