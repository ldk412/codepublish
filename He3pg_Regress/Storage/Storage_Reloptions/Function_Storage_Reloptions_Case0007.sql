-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证非布尔选项的名称指定，预期失败
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor);
-- ERROR:  invalid value for integer option "fillfactor": true