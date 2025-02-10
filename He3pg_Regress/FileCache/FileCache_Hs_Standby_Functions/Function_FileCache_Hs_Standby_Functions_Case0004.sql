-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang 
-- 执行 pg_switch_wal() 函数，预期成功
select pg_switch_wal();
-- 预期结果：
--  pg_switch_wal
--  --------------
--  <some_lsn>
--  (1 row)