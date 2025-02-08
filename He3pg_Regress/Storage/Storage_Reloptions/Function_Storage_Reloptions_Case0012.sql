-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 RESET 操作失败（指定值），预期失败
ALTER TABLE reloptions_test RESET (fillfactor=12);
-- ERROR:  RESET must not include values for parameters