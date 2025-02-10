-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang 
-- 查询 pg_locks 表，预期返回启动进程的锁信息
select locktype, virtualxid, virtualtransaction, mode, granted
from pg_locks where virtualxid = '1/1';
-- 预期结果：
--   locktype  | virtualxid | virtualtransaction |     mode      | granted
--  ------------+------------+--------------------+---------------+---------
--  (0 row)