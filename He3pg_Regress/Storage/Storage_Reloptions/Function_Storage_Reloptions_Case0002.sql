-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证超出范围的 fillfactor 值，预期失败
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor=2);
-- ERROR:  value 2 out of bounds for option "fillfactor"
-- DETAIL:  Valid values are between "10" and "100".
CREATE TABLE reloptions_test2(i INT) WITH (fillfactor=110);
-- ERROR:  value 110 out of bounds for option "fillfactor"
-- DETAIL:  Valid values are between "10" and "100".