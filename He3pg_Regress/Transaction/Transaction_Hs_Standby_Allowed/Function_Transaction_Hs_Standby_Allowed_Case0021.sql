-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 允许的命令
CHECKPOINT;
DISCARD ALL;
-- 预期：成功执行允许的命令