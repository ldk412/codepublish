-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 设置参数
SET synchronous_commit = on;
SHOW synchronous_commit;
-- 预期：成功设置参数并显示当前值
-- 结果：
--  synchronous_commit
-- --------------------
--  on
-- (1 row)
RESET synchronous_commit;
DISCARD TEMP;
DISCARD ALL;