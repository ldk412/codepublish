-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 设置事务为读写模式
SET transaction_read_only = off;
-- 预期成功