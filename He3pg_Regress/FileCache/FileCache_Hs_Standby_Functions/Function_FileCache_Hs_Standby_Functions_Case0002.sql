-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang 
-- 检查 txid_current_snapshot() 函数，预期成功
select length(txid_current_snapshot()::text) >= 4;
-- 预期结果：
--  ?column?
--  ----------
--  t
--  (1 row)