-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证索引的 fillfactor 范围，预期失败
CREATE INDEX reloptions_test_idx2 ON reloptions_test (s) WITH (fillfactor=1);
-- ERROR:  value 1 out of bounds for option "fillfactor"
-- DETAIL:  Valid values are between "10" and "100".
CREATE INDEX reloptions_test_idx2 ON reloptions_test (s) WITH (fillfactor=130);
-- ERROR:  value 130 out of bounds for option "fillfactor"
-- DETAIL:  Valid values are between "10" and "100".