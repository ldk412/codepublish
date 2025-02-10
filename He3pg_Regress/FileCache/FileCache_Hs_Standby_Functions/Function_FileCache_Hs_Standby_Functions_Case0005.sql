-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang
-- 执行 pg_backup_start 函数，预期成功
SELECT pg_backup_start('test_backup', true);
-- 执行 pg_backup_stop 函数，预期成功
SELECT pg_backup_stop(true);
-- 预期结果：
--  pg_backup_stop
--  ---------------
--  <lsn_value>
--  (1 row)