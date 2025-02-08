-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证重复的选项，预期失败
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor=30, fillfactor=40);
-- ERROR:  parameter "fillfactor" specified more than once